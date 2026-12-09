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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp2 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp12 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp13 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp14 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp15 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp17 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp20 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp24 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp25 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp29 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp31 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp33 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp34 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp35 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp37 := (ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp38 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp39 := (Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp40 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp42 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp43 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp44 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp46 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp47 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp48 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp49 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp50 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp51 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp52 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp53 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp56 := (Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp57 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp59 := (Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp60 := (Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp61 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp62 := (Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp64 := (Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp65 := (Circle × Circle) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp66 := (Circle × Circle) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact560 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp39)) :=
  propLogic46 _ _ _ Shared01.fact563 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact551 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp39)) :=
  propLogic46 _ _ _ Shared01.fact565 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact546 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact566 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact559 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic46 _ _ _ Shared01.fact528 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact554 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact529 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact532 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic3 _ _ Shared03.fact1140 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
private theorem fact12 : TopologyByExample.CoreCompactSpace (Circle × Circle) :=
  propLogic84 _ _ fact11 fact11 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact13 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic50 _ _ _ fact12 Shared01.fact543 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : CompactSpace (sp39) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared01.fact537 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : LocallyCompactSpace (Circle × Circle) :=
  propLogic84 _ _ Shared03.fact1140 Shared03.fact1140 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact16 : LocallyCompactSpace (sp39) :=
  propLogic50 _ _ _ fact15 Shared01.fact552 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic123 _ _ _ _ _ Shared03.fact1134 Shared03.fact1141 Shared03.fact1136 Shared03.fact1149 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
private theorem fact18 : ¬(PrespectralSpace Circle) :=
  propLogic2 _ _ _ Shared03.fact1142 fact17 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (Circle)))
private theorem fact19 : ¬(PrespectralSpace (Circle × Circle)) :=
  have _h41 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h42 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic82 _ _ fact18 («conditional_rule.product-compact-open-basis» (X := (Circle)) (Y := (Circle)))
private theorem fact20 : ¬(PrespectralSpace (sp39)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic50 _ _ _ Shared03.fact1147 Shared01.fact535 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : FirstCountableTopology Circle :=
  propLogic3 _ _ Shared03.fact1136 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace Circle) :=
  propLogic76 _ _ _ _ Shared03.fact1157 fact22 Shared03.fact1152 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (Circle)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (Circle × Circle)) :=
  have _h53 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h54 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic82 _ _ fact23 («conditional_rule.product-noetherian» (X := (Circle)) (Y := (Circle)))
private theorem fact25 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic43 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact569 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact27 : ¬(Finite (sp39)) :=
  propLogic46 _ _ _ Shared01.fact548 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact28 : ¬(Countable (sp39)) :=
  propLogic46 _ _ _ Shared01.fact544 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact29 : ¬(FirstCountableTopology (sp39)) :=
  propLogic46 _ _ _ Shared01.fact549 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact30 : ¬(SecondCountableTopology (sp39)) :=
  propLogic46 _ _ _ Shared01.fact555 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact31 : ¬(BaireSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact531 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact32 : T0Space (sp39) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared01.fact561 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact33 : TopologyByExample.TDSpace (sp48) :=
  propLogic50 _ _ _ Shared03.fact1160 Shared02.fact633 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(T1Space (sp48)) :=
  propLogic46 _ _ _ Shared02.fact635 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact628 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(T2Space (sp48)) :=
  propLogic46 _ _ _ Shared02.fact637 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact624 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact638 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact632 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic46 _ _ _ Shared02.fact613 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact630 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact614 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact616 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic50 _ _ _ fact12 Shared02.fact622 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : CompactSpace (sp48) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared02.fact620 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : LocallyCompactSpace (sp48) :=
  propLogic50 _ _ _ fact15 Shared02.fact629 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact47 : ¬(PrespectralSpace (sp48)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact48 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic50 _ _ _ Shared03.fact1147 Shared02.fact618 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact49 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic43 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact641 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact51 : ¬(Finite (sp48)) :=
  propLogic46 _ _ _ Shared02.fact625 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(Countable (sp48)) :=
  propLogic46 _ _ _ Shared02.fact623 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(FirstCountableTopology (sp48)) :=
  propLogic46 _ _ _ Shared02.fact626 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : ¬(SecondCountableTopology (sp48)) :=
  propLogic46 _ _ _ Shared02.fact631 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact55 : ¬(BaireSpace (sp48)) :=
  propLogic46 _ _ _ Shared02.fact615 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : T0Space (sp48) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared02.fact634 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact57 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic46 _ _ _ Shared01.fact521 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact58 : ¬(T1Space (sp47)) :=
  propLogic46 _ _ _ Shared01.fact524 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact59 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic46 _ _ _ Shared01.fact515 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact60 : ¬(T2Space (sp47)) :=
  propLogic46 _ _ _ Shared01.fact525 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact61 : TopologyByExample.DSpace (sp47) :=
  propLogic50 _ _ _ Shared03.fact1156 Shared01.fact512 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact62 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic46 _ _ _ Shared01.fact526 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact63 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic46 _ _ _ Shared01.fact520 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact64 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic46 _ _ _ Shared01.fact500 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact65 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic46 _ _ _ Shared01.fact517 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact66 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic46 _ _ _ Shared01.fact501 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact67 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic46 _ _ _ Shared01.fact503 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact68 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic50 _ _ _ fact12 Shared01.fact508 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact69 : CompactSpace (sp47) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared01.fact506 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact70 : LocallyCompactSpace (sp47) :=
  propLogic50 _ _ _ fact15 Shared01.fact516 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact71 : ¬(PrespectralSpace (sp47)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact72 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic50 _ _ _ Shared03.fact1147 Shared01.fact505 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic43 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact74 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic46 _ _ _ Shared01.fact527 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact75 : ¬(Finite (sp47)) :=
  propLogic46 _ _ _ Shared01.fact513 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact76 : ¬(Countable (sp47)) :=
  propLogic46 _ _ _ Shared01.fact510 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact77 : ¬(FirstCountableTopology (sp47)) :=
  propLogic46 _ _ _ Shared01.fact514 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact78 : ¬(SecondCountableTopology (sp47)) :=
  propLogic46 _ _ _ Shared01.fact519 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact79 : ¬(BaireSpace (sp47)) :=
  propLogic46 _ _ _ Shared01.fact502 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact80 : T0Space (sp47) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared01.fact522 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact81 : TopologyByExample.TDSpace (sp59) :=
  propLogic77 _ _ _ Shared03.fact1160 Shared02.fact267 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact82 : T1Space (sp59) :=
  propLogic77 _ _ _ Shared03.fact1163 Shared02.fact252 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact83 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact769 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact84 : ¬(T2Space (sp59)) :=
  propLogic61 _ _ _ Shared02.fact781 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact85 : TopologyByExample.DSpace (sp59) :=
  propLogic77 _ _ _ Shared03.fact1156 Shared02.fact253 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact264 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact265 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic61 _ _ _ Shared02.fact236 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact260 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact239 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact238 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic77 _ _ _ fact12 Shared02.fact250 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : CompactSpace (sp59) :=
  propLogic77 _ _ _ Shared03.fact1148 Shared02.fact753 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : LocallyCompactSpace (sp59) :=
  propLogic77 _ _ _ fact15 Shared02.fact249 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : ¬(PrespectralSpace (sp59)) :=
  propLogic56 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic77 _ _ _ Shared03.fact1147 Shared02.fact245 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic56 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact785 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact99 : ¬(Finite (sp59)) :=
  propLogic61 _ _ _ Shared02.fact255 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : ¬(Countable (sp59)) :=
  propLogic56 _ _ _ Shared03.fact1153 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact101 : ¬(FirstCountableTopology (sp59)) :=
  propLogic61 _ _ _ Shared02.fact235 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(SecondCountableTopology (sp59)) :=
  propLogic61 _ _ _ Shared02.fact262 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact103 : ¬(BaireSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact241 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : T0Space (sp59) :=
  propLogic77 _ _ _ Shared03.fact1162 Shared02.fact269 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact105 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic43 _ _ _ Shared03.fact432 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact106 : ¬(T1Space (sp22)) :=
  propLogic43 _ _ _ Shared01.fact145 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic43 _ _ _ Shared01.fact139 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : ¬(T2Space (sp22)) :=
  propLogic43 _ _ _ Shared01.fact146 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic46 _ _ _ Shared02.fact791 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic43 _ _ _ Shared03.fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic43 _ _ _ Shared03.fact429 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic43 _ _ _ Shared03.fact375 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic46 _ _ _ Shared02.fact797 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic43 _ _ _ Shared03.fact381 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic43 _ _ _ Shared03.fact380 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic43 _ _ _ Shared03.fact390 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(CompactSpace (sp22)) :=
  propLogic43 _ _ _ Shared03.fact415 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic43 _ _ _ Shared03.fact391 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(PrespectralSpace (sp22)) :=
  propLogic43 _ _ _ Shared03.fact392 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic46 _ _ _ Shared02.fact788 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic43 _ _ _ Shared03.fact416 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic43 _ _ _ Shared01.fact148 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : ¬(Finite (sp22)) :=
  propLogic43 _ _ _ Shared03.fact408 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact124 : Countable (sp22) :=
  propLogic50 _ _ _ Shared03.fact378 Shared02.fact790 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact125 : ¬(FirstCountableTopology (sp22)) :=
  propLogic43 _ _ _ Shared03.fact374 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : ¬(SecondCountableTopology (sp22)) :=
  propLogic43 _ _ _ Shared03.fact379 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact127 : ¬(BaireSpace (sp22)) :=
  propLogic43 _ _ _ Shared01.fact130 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact128 : T0Space (sp22) :=
  propLogic50 _ _ _ Shared03.fact436 Shared02.fact800 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact129 : ¬(TopologyByExample.TDSpace (sp53)) :=
  have _h264 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h265 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact432 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact130 : ¬(T1Space (sp53)) :=
  have _h268 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h269 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared01.fact145 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact131 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h272 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h273 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic69 _ _ _ Shared01.fact139 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact132 : ¬(T2Space (sp53)) :=
  have _h276 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h277 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared01.fact146 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact133 : TopologyByExample.DSpace (sp53) :=
  propLogic15 _ _ _ Shared03.fact1181 Shared03.fact405 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact134 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  have _h282 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h283 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic70 _ _ _ _ _ Shared03.fact428 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact135 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  have _h286 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h287 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact429 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact136 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h290 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h291 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact375 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact137 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h294 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h295 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact1185 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact138 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h298 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h299 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact381 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact139 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h302 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h303 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact380 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact140 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  have _h306 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h307 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact390 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact141 : ¬(CompactSpace (sp53)) :=
  have _h310 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h311 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact415 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact142 : ¬(LocallyCompactSpace (sp53)) :=
  have _h314 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h315 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic69 _ _ _ Shared03.fact391 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact143 : ¬(PrespectralSpace (sp53)) :=
  have _h318 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h319 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact392 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact144 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h322 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h323 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic67 _ _ _ _ _ Shared03.fact1174 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact145 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h326 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h327 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact416 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact146 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h330 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h331 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared01.fact148 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact147 : ¬(Finite (sp53)) :=
  have _h334 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h335 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact408 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact148 : Countable (sp53) :=
  propLogic15 _ _ _ Shared03.fact1180 Shared03.fact378 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact149 : ¬(FirstCountableTopology (sp53)) :=
  have _h340 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic19 _ _ Shared03.fact374 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact150 : ¬(SecondCountableTopology (sp53)) :=
  have _h343 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic19 _ _ Shared03.fact379 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact151 : ¬(BaireSpace (sp53)) :=
  have _h346 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h347 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic86 _ _ _ _ _ _ _ Shared01.fact130 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact152 : T0Space (sp53) :=
  propLogic15 _ _ _ Shared03.fact1187 Shared03.fact436 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact153 : TopologyByExample.TDSpace (sp37) :=
  propLogic75 _ _ _ Shared01.fact761 Shared02.fact776 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp42)))
private theorem fact154 : T1Space (sp37) :=
  propLogic75 _ _ _ Shared01.fact647 Shared02.fact779 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp42)))
private theorem fact155 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic74 _ _ _ Shared02.fact770 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact156 : ¬(T2Space (sp37)) :=
  propLogic74 _ _ _ Shared02.fact782 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp42)))
private theorem fact157 : TopologyByExample.DSpace (sp37) :=
  propLogic75 _ _ _ Shared01.fact757 Shared02.fact767 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact158 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic74 _ _ _ Shared02.fact783 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp42)))
private theorem fact159 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic74 _ _ _ Shared02.fact774 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp42)))
private theorem fact160 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic74 _ _ _ Shared02.fact746 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp42)))
private theorem fact161 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic74 _ _ _ Shared02.fact772 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp42)))
private theorem fact162 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic74 _ _ _ Shared02.fact747 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact163 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic74 _ _ _ Shared02.fact749 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact164 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic73 _ _ _ Shared01.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact165 : ¬(CompactSpace (sp37)) :=
  propLogic73 _ _ _ Shared01.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact166 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic73 _ _ _ Shared01.fact631 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact167 : ¬(PrespectralSpace (sp37)) :=
  propLogic73 _ _ _ Shared01.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp42)))
private theorem fact168 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic74 _ _ _ Shared02.fact751 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp42)))
private theorem fact169 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h385 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h386 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic43 _ _ _ Shared03.fact1184 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact170 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic74 _ _ _ fact169 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp42)))
private theorem fact171 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic74 _ _ _ Shared02.fact786 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp42)))
private theorem fact172 : ¬(Finite (sp42)) :=
  have _h393 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h394 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared02.fact255 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact173 : ¬(Finite (sp37)) :=
  propLogic74 _ _ _ fact172 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp42)))
private theorem fact174 : Countable (sp37) :=
  propLogic75 _ _ _ Shared01.fact626 Shared02.fact764 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact175 : ¬(FirstCountableTopology (sp37)) :=
  propLogic74 _ _ _ Shared02.fact768 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact176 : ¬(SecondCountableTopology (sp37)) :=
  propLogic74 _ _ _ Shared02.fact773 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact177 : ¬(BaireSpace (sp37)) :=
  propLogic74 _ _ _ Shared02.fact748 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp42)))
private theorem fact178 : T0Space (sp37) :=
  propLogic75 _ _ _ Shared01.fact664 Shared02.fact778 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp42)))
private theorem fact179 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic44 _ _ fact105 («conditional_rule.open-extension-t-d» (X := (sp22)))
private theorem fact180 : ¬(T1Space (sp9)) :=
  have h411 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h411
  have _h410 : Nonempty (sp22) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact181 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have h415 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h415
  have _h414 : Nonempty (sp22) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact182 : ¬(T2Space (sp9)) :=
  have h419 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h419
  have _h418 : Nonempty (sp22) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact183 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic44 _ _ fact109 («conditional_rule.open-extension-d-space» (X := (sp22)))
private theorem fact184 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic44 _ _ fact110 («conditional_rule.open-extension-well-filtered» (X := (sp22)))
private theorem fact185 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic44 _ _ fact111 («conditional_rule.open-extension-sober» (X := (sp22)))
private theorem fact186 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic44 _ _ fact112 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact187 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic44 _ _ fact113 («conditional_rule.open-extension-scott» (X := (sp22)))
private theorem fact188 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic44 _ _ fact114 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact189 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic44 _ _ fact115 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact190 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic44 _ _ fact116 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact191 : CompactSpace (sp9) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp22)))
private theorem fact192 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic44 _ _ fact118 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact193 : ¬(PrespectralSpace (sp9)) :=
  propLogic44 _ _ fact119 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact194 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic44 _ _ fact120 («conditional_rule.open-extension-coherent» (X := (sp22)))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic44 _ _ fact121 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp9)) :=
  have h449 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h449
  have _h448 : Nonempty (sp22) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact197 : ¬(Finite (sp9)) :=
  propLogic44 _ _ fact123 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact198 : Countable (sp9) :=
  propLogic12 _ _ fact124 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact199 : ¬(FirstCountableTopology (sp9)) :=
  propLogic44 _ _ fact125 («conditional_rule.open-extension-first-countable» (X := (sp22)))
private theorem fact200 : ¬(SecondCountableTopology (sp9)) :=
  propLogic44 _ _ fact126 («conditional_rule.open-extension-second-countable» (X := (sp22)))
private theorem fact201 : ¬(BaireSpace (sp9)) :=
  propLogic44 _ _ fact127 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact202 : T0Space (sp9) :=
  propLogic12 _ _ fact128 («conditional_rule.open-extension-t0» (X := (sp22)))
private theorem fact203 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic44 _ _ fact129 («conditional_rule.open-extension-t-d» (X := (sp53)))
private theorem fact204 : ¬(T1Space (sp30)) :=
  have h467 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h467
  have h468 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h468
  have _h466 : Nonempty (sp53) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact205 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h472 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h472
  have h473 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h473
  have _h471 : Nonempty (sp53) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact206 : ¬(T2Space (sp30)) :=
  have h477 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h477
  have h478 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h478
  have _h476 : Nonempty (sp53) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact207 : TopologyByExample.DSpace (sp30) :=
  propLogic12 _ _ fact133 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact208 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic44 _ _ fact134 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact209 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic44 _ _ fact135 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact210 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic44 _ _ fact136 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact211 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic44 _ _ fact137 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact212 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic44 _ _ fact138 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact213 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic44 _ _ fact139 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact214 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic44 _ _ fact140 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact215 : CompactSpace (sp30) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact216 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic44 _ _ fact142 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact217 : ¬(PrespectralSpace (sp30)) :=
  propLogic44 _ _ fact143 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact218 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic44 _ _ fact144 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic44 _ _ fact145 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h508 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h508
  have h509 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h509
  have _h507 : Nonempty (sp53) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact221 : ¬(Finite (sp30)) :=
  propLogic44 _ _ fact147 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact222 : Countable (sp30) :=
  propLogic12 _ _ fact148 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact223 : ¬(FirstCountableTopology (sp30)) :=
  propLogic44 _ _ fact149 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact224 : ¬(SecondCountableTopology (sp30)) :=
  propLogic44 _ _ fact150 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact225 : ¬(BaireSpace (sp30)) :=
  propLogic44 _ _ fact151 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact226 : T0Space (sp30) :=
  propLogic12 _ _ fact152 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact227 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact735 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact228 : ¬(T1Space (sp11)) :=
  propLogic43 _ _ _ Shared03.fact738 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact229 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic43 _ _ _ Shared01.fact802 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact230 : ¬(T2Space (sp11)) :=
  propLogic43 _ _ _ Shared01.fact808 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact231 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact720 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact232 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact732 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact233 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact733 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact234 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic43 _ _ _ Shared03.fact1113 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact235 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic75 _ _ _ Shared03.fact892 Shared03.fact1019 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact236 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic50 _ _ _ Shared03.fact1128 fact235 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact237 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact1115 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact238 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic73 _ _ _ Shared03.fact869 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact239 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic46 _ _ _ fact238 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact240 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic75 _ _ _ Shared03.fact879 Shared03.fact1003 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact241 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic50 _ _ _ Shared03.fact717 fact240 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact242 : ¬(CompactSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact711 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact243 : LocallyCompactSpace (sp33) :=
  propLogic75 _ _ _ Shared03.fact878 Shared03.fact1013 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact244 : LocallyCompactSpace (sp11) :=
  propLogic50 _ _ _ Shared03.fact716 fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact245 : ¬(PrespectralSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact713 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact246 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic74 _ _ _ Shared03.fact995 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact247 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic46 _ _ _ fact246 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact248 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic43 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic43 _ _ _ Shared01.fact809 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact250 : ¬(Finite (sp11)) :=
  propLogic43 _ _ _ Shared01.fact799 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact251 : ¬(Countable (sp11)) :=
  propLogic43 _ _ _ Shared03.fact1112 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact252 : FirstCountableTopology (sp33) :=
  propLogic75 _ _ _ Shared03.fact885 Shared03.fact1010 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact253 : FirstCountableTopology (sp11) :=
  propLogic50 _ _ _ Shared03.fact724 fact252 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact254 : ¬(SecondCountableTopology (sp33)) :=
  propLogic74 _ _ _ Shared03.fact1021 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact255 : ¬(SecondCountableTopology (sp11)) :=
  propLogic46 _ _ _ fact254 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact256 : ¬(BaireSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact707 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact257 : T0Space (sp33) :=
  propLogic75 _ _ _ Shared03.fact865 Shared03.fact1024 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact258 : T0Space (sp11) :=
  propLogic50 _ _ _ Shared03.fact731 fact257 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact259 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic44 _ _ fact227 («conditional_rule.open-extension-t-d» (X := (sp11)))
private theorem fact260 : ¬(T1Space (sp1)) :=
  have h591 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h591
  have _h590 : Nonempty (sp11) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp11)))
private theorem fact261 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have h595 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h595
  have _h594 : Nonempty (sp11) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp11)))
private theorem fact262 : ¬(T2Space (sp1)) :=
  have h599 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h599
  have _h598 : Nonempty (sp11) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp11)))
private theorem fact263 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic44 _ _ fact231 («conditional_rule.open-extension-d-space» (X := (sp11)))
private theorem fact264 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic44 _ _ fact232 («conditional_rule.open-extension-well-filtered» (X := (sp11)))
private theorem fact265 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic44 _ _ fact233 («conditional_rule.open-extension-sober» (X := (sp11)))
private theorem fact266 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic44 _ _ fact234 («conditional_rule.open-extension-alexandrov» (X := (sp11)))
private theorem fact267 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic12 _ _ fact236 («conditional_rule.open-extension-scott» (X := (sp11)))
private theorem fact268 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic44 _ _ fact237 («conditional_rule.open-extension-b-space» (X := (sp11)))
private theorem fact269 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic44 _ _ fact239 («conditional_rule.open-extension-c-space» (X := (sp11)))
private theorem fact270 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic12 _ _ fact241 («conditional_rule.open-extension-core-compact» (X := (sp11)))
private theorem fact271 : CompactSpace (sp1) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp11)))
private theorem fact272 : LocallyCompactSpace (sp1) :=
  propLogic12 _ _ fact244 («conditional_rule.open-extension-locally-compact» (X := (sp11)))
private theorem fact273 : ¬(PrespectralSpace (sp1)) :=
  propLogic44 _ _ fact245 («conditional_rule.open-extension-compact-open-basis» (X := (sp11)))
private theorem fact274 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic44 _ _ fact247 («conditional_rule.open-extension-coherent» (X := (sp11)))
private theorem fact275 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic44 _ _ fact248 («conditional_rule.open-extension-noetherian» (X := (sp11)))
private theorem fact276 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h629 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h629
  have _h628 : Nonempty (sp11) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact277 : ¬(Finite (sp1)) :=
  propLogic44 _ _ fact250 («conditional_rule.open-extension-finite» (X := (sp11)))
private theorem fact278 : ¬(Countable (sp1)) :=
  propLogic44 _ _ fact251 («conditional_rule.open-extension-countable» (X := (sp11)))
private theorem fact279 : FirstCountableTopology (sp1) :=
  propLogic12 _ _ fact253 («conditional_rule.open-extension-first-countable» (X := (sp11)))
private theorem fact280 : ¬(SecondCountableTopology (sp1)) :=
  propLogic44 _ _ fact255 («conditional_rule.open-extension-second-countable» (X := (sp11)))
private theorem fact281 : ¬(BaireSpace (sp1)) :=
  propLogic44 _ _ fact256 («conditional_rule.open-extension-baire» (X := (sp11)))
private theorem fact282 : T0Space (sp1) :=
  propLogic12 _ _ fact258 («conditional_rule.open-extension-t0» (X := (sp11)))
private theorem fact283 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic73 _ _ _ Shared03.fact866 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact284 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic46 _ _ _ fact283 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact285 : ¬(T1Space (sp12)) :=
  propLogic43 _ _ _ Shared03.fact780 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact286 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic43 _ _ _ Shared03.fact769 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact287 : ¬(T2Space (sp12)) :=
  propLogic43 _ _ _ Shared03.fact782 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact288 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic43 _ _ _ Shared03.fact762 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact289 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic43 _ _ _ Shared03.fact774 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact290 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic43 _ _ _ Shared03.fact775 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact291 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic73 _ _ _ Shared03.fact867 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact292 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic46 _ _ _ fact291 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact293 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic50 _ _ _ Shared03.fact1062 fact235 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact294 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic73 _ _ _ Shared03.fact870 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact295 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic46 _ _ _ fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact296 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic46 _ _ _ fact238 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact297 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic50 _ _ _ Shared03.fact759 fact240 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact298 : ¬(CompactSpace (sp33)) :=
  propLogic74 _ _ _ Shared03.fact997 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact299 : ¬(CompactSpace (sp12)) :=
  propLogic46 _ _ _ fact298 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact300 : LocallyCompactSpace (sp12) :=
  propLogic50 _ _ _ Shared03.fact758 fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact301 : PrespectralSpace (sp33) :=
  propLogic75 _ _ _ Shared03.fact877 Shared03.fact1001 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact302 : PrespectralSpace (sp12) :=
  propLogic50 _ _ _ Shared03.fact1046 fact301 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact303 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic46 _ _ _ fact246 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact304 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic74 _ _ _ Shared03.fact1015 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact305 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic46 _ _ _ fact304 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact306 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic43 _ _ _ Shared03.fact1079 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact307 : ¬(Finite (sp12)) :=
  propLogic43 _ _ _ Shared03.fact768 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact308 : ¬(Countable (sp33)) :=
  propLogic74 _ _ _ Shared03.fact1005 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact309 : ¬(Countable (sp12)) :=
  propLogic46 _ _ _ fact308 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact310 : FirstCountableTopology (sp12) :=
  propLogic50 _ _ _ Shared03.fact766 fact252 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact311 : ¬(SecondCountableTopology (sp12)) :=
  propLogic46 _ _ _ fact254 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact312 : ¬(BaireSpace (sp12)) :=
  propLogic43 _ _ _ Shared03.fact745 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact313 : T0Space (sp12) :=
  propLogic50 _ _ _ Shared03.fact773 fact257 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact314 : TopologyByExample.TDSpace (sp31) :=
  propLogic50 _ _ _ Shared03.fact1160 Shared02.fact488 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : ¬(T1Space (sp31)) :=
  propLogic46 _ _ _ Shared02.fact490 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic46 _ _ _ Shared02.fact483 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : ¬(T2Space (sp31)) :=
  propLogic46 _ _ _ Shared02.fact491 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic46 _ _ _ Shared02.fact480 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic46 _ _ _ Shared02.fact492 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic46 _ _ _ Shared02.fact487 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : ¬(AlexandrovDiscrete Circle) :=
  propLogic17 _ _ _ Shared03.fact1154 Shared03.fact1150 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Circle)))
private theorem fact322 : ¬(AlexandrovDiscrete (Circle × Circle)) :=
  have _h723 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h724 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic82 _ _ fact321 («conditional_rule.product-alexandrov» (X := (Circle)) (Y := (Circle)))
private theorem fact323 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic43 _ _ _ fact322 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact324 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic46 _ _ _ Shared02.fact485 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(TopologyByExample.BSpace Circle) :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Circle)))
private theorem fact326 : ¬(TopologyByExample.BSpace (Circle × Circle)) :=
  have _h733 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h734 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic82 _ _ fact325 («conditional_rule.product-b-space» (X := (Circle)) (Y := (Circle)))
private theorem fact327 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic43 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(TopologyByExample.CSpace Circle) :=
  propLogic10 _ _ _ Shared03.fact1159 fact321 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Circle)))
private theorem fact329 : ¬(TopologyByExample.CSpace (Circle × Circle)) :=
  have _h741 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h742 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic82 _ _ fact328 («conditional_rule.product-c-space» (X := (Circle)) (Y := (Circle)))
private theorem fact330 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic43 _ _ _ fact329 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact331 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic50 _ _ _ fact12 Shared02.fact478 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : CompactSpace (sp31) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared02.fact476 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact333 : LocallyCompactSpace (sp31) :=
  propLogic50 _ _ _ fact15 Shared02.fact484 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(PrespectralSpace (sp31)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic50 _ _ _ Shared03.fact1147 Shared02.fact475 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic43 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact337 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic46 _ _ _ Shared02.fact493 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact338 : ¬(Finite (sp31)) :=
  propLogic46 _ _ _ Shared02.fact481 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact339 : ¬(Countable (sp31)) :=
  propLogic46 _ _ _ Shared02.fact479 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact340 : FirstCountableTopology (Circle × Circle) :=
  propLogic84 _ _ fact22 fact22 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact341 : FirstCountableTopology (sp31) :=
  propLogic50 _ _ _ fact340 Shared02.fact482 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact342 : ¬(SecondCountableTopology (sp31)) :=
  propLogic46 _ _ _ Shared02.fact486 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(BaireSpace (sp31)) :=
  propLogic46 _ _ _ Shared02.fact472 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact344 : T0Space (sp31) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared02.fact489 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact345 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic74 _ _ _ Shared02.fact952 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact346 : ¬(T1Space (sp51)) :=
  propLogic56 _ _ _ Shared03.fact780 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact347 : ¬(T1Space (sp34)) :=
  propLogic74 _ _ _ fact346 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact348 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic56 _ _ _ Shared03.fact769 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic74 _ _ _ fact348 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact350 : ¬(T2Space (sp51)) :=
  propLogic56 _ _ _ Shared03.fact782 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact351 : ¬(T2Space (sp34)) :=
  propLogic74 _ _ _ fact350 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact352 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic74 _ _ _ Shared02.fact946 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic74 _ _ _ Shared02.fact954 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic74 _ _ _ Shared02.fact951 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic74 _ _ _ Shared02.fact937 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact356 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact849 Shared02.fact949 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic74 _ _ _ Shared02.fact938 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic74 _ _ _ Shared02.fact940 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact826 Shared02.fact945 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact360 : ¬(CompactSpace (sp34)) :=
  propLogic73 _ _ _ Shared03.fact820 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact361 : LocallyCompactSpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact825 Shared02.fact948 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact362 : PrespectralSpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact1000 Shared02.fact944 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact363 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic75 _ _ _ Shared02.fact54 Shared02.fact942 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic73 _ _ _ Shared03.fact839 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic56 _ _ _ Shared03.fact1079 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic74 _ _ _ fact365 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact367 : ¬(Finite (sp34)) :=
  propLogic73 _ _ _ Shared03.fact819 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact368 : ¬(Countable (sp34)) :=
  propLogic73 _ _ _ Shared03.fact830 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact369 : FirstCountableTopology (sp34) :=
  propLogic75 _ _ _ Shared03.fact883 Shared02.fact947 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact370 : ¬(SecondCountableTopology (sp34)) :=
  propLogic73 _ _ _ Shared03.fact853 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact371 : ¬(BaireSpace (sp34)) :=
  propLogic74 _ _ _ Shared02.fact939 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact372 : T0Space (sp34) :=
  propLogic75 _ _ _ Shared03.fact856 Shared02.fact953 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact373 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic73 _ _ _ Shared03.fact735 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact374 : ¬(T1Space (sp17)) :=
  propLogic73 _ _ _ Shared03.fact738 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact375 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic73 _ _ _ Shared01.fact802 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact376 : ¬(T2Space (sp17)) :=
  propLogic73 _ _ _ Shared01.fact808 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact377 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic73 _ _ _ Shared03.fact720 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact378 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic73 _ _ _ Shared03.fact732 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact379 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic73 _ _ _ Shared03.fact733 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact380 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic73 _ _ _ Shared03.fact1113 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact381 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic77 _ _ _ Shared02.fact340 Shared03.fact892 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact382 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact1128 fact381 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact383 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic73 _ _ _ Shared03.fact1115 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact384 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic61 _ _ _ Shared03.fact869 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact385 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic74 _ _ _ fact384 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact386 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact677 Shared03.fact879 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact387 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact717 fact386 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact388 : ¬(CompactSpace (sp17)) :=
  propLogic73 _ _ _ Shared03.fact711 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact389 : LocallyCompactSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact676 Shared03.fact878 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact390 : LocallyCompactSpace (sp17) :=
  propLogic75 _ _ _ Shared03.fact716 fact389 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact391 : ¬(PrespectralSpace (sp17)) :=
  propLogic73 _ _ _ Shared03.fact713 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact392 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic56 _ _ _ Shared03.fact670 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact393 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic74 _ _ _ fact392 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic73 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic73 _ _ _ Shared01.fact809 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact396 : ¬(Finite (sp17)) :=
  propLogic73 _ _ _ Shared01.fact799 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact397 : ¬(Countable (sp17)) :=
  propLogic73 _ _ _ Shared03.fact1112 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact398 : FirstCountableTopology (sp52) :=
  propLogic77 _ _ _ Shared03.fact1009 Shared03.fact885 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact399 : FirstCountableTopology (sp17) :=
  propLogic75 _ _ _ Shared03.fact724 fact398 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact400 : SecondCountableTopology (sp52) :=
  propLogic77 _ _ _ Shared03.fact1067 Shared03.fact884 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact401 : SecondCountableTopology (sp17) :=
  propLogic75 _ _ _ Shared03.fact723 fact400 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact402 : ¬(BaireSpace (sp17)) :=
  propLogic73 _ _ _ Shared03.fact707 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact403 : T0Space (sp52) :=
  propLogic77 _ _ _ Shared03.fact690 Shared03.fact865 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact404 : T0Space (sp17) :=
  propLogic75 _ _ _ Shared03.fact731 fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact405 : TopologyByExample.TDSpace (sp38) :=
  propLogic50 _ _ _ Shared03.fact1160 Shared03.fact577 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact406 : ¬(T1Space (sp38)) :=
  propLogic46 _ _ _ Shared03.fact580 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact569 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact408 : ¬(T2Space (sp38)) :=
  propLogic46 _ _ _ Shared03.fact582 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact409 : TopologyByExample.DSpace (sp38) :=
  propLogic50 _ _ _ Shared03.fact1156 Shared03.fact562 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact410 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact583 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact576 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact412 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic46 _ _ _ Shared03.fact545 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact573 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact414 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact548 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact415 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact550 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact416 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic50 _ _ _ fact12 Shared03.fact559 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact417 : CompactSpace (sp38) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared03.fact553 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact418 : LocallyCompactSpace (sp38) :=
  propLogic50 _ _ _ fact15 Shared03.fact570 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact419 : ¬(PrespectralSpace (sp38)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact420 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact551 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact571 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact586 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact423 : ¬(Finite (sp38)) :=
  propLogic46 _ _ _ Shared03.fact566 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact424 : ¬(Countable (sp38)) :=
  propLogic43 _ _ _ Shared03.fact1153 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact425 : FirstCountableTopology (sp38) :=
  propLogic50 _ _ _ fact340 Shared03.fact567 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact426 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic4 _ _ Shared03.fact1136 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)))
private theorem fact427 : SecondCountableTopology Circle :=
  propLogic25 _ _ _ Shared03.fact1135 fact426 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)))
private theorem fact428 : SecondCountableTopology (Circle × Circle) :=
  propLogic84 _ _ fact427 fact427 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact429 : SecondCountableTopology (sp38) :=
  propLogic50 _ _ _ fact428 Shared03.fact575 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact430 : ¬(BaireSpace (sp38)) :=
  propLogic46 _ _ _ Shared03.fact549 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact431 : T0Space (sp38) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared03.fact578 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact432 : TopologyByExample.TDSpace (sp40) :=
  propLogic50 _ _ _ Shared03.fact1160 Shared03.fact363 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact433 : T1Space (sp40) :=
  propLogic50 _ _ _ Shared03.fact1163 Shared00.fact596 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact434 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic46 _ _ _ Shared00.fact584 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact435 : ¬(T2Space (sp40)) :=
  propLogic46 _ _ _ Shared00.fact597 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact436 : TopologyByExample.DSpace (sp40) :=
  propLogic50 _ _ _ Shared03.fact1156 Shared03.fact337 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact437 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact371 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact438 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact359 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact439 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic46 _ _ _ Shared03.fact314 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact440 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact353 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact441 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact318 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact442 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact327 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact443 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic50 _ _ _ fact12 Shared00.fact576 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact444 : CompactSpace (sp40) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared00.fact570 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact445 : LocallyCompactSpace (sp40) :=
  propLogic50 _ _ _ fact15 Shared00.fact585 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : ¬(PrespectralSpace (sp40)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact447 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact330 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact449 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic46 _ _ _ Shared00.fact599 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : ¬(Finite (sp40)) :=
  propLogic46 _ _ _ Shared03.fact340 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact451 : ¬(Countable (sp40)) :=
  propLogic46 _ _ _ Shared03.fact333 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact452 : FirstCountableTopology (sp40) :=
  propLogic50 _ _ _ fact340 Shared03.fact346 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact453 : SecondCountableTopology (sp40) :=
  propLogic50 _ _ _ fact428 Shared03.fact355 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact454 : ¬(BaireSpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact325 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact455 : T0Space (sp40) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared03.fact367 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact456 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic44 _ _ fact373 («conditional_rule.open-extension-t-d» (X := (sp17)))
private theorem fact457 : ¬(T1Space (sp7)) :=
  have h999 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h999
  have _h998 : Nonempty (sp17) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact458 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have h1003 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1003
  have _h1002 : Nonempty (sp17) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact459 : ¬(T2Space (sp7)) :=
  have h1007 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1007
  have _h1006 : Nonempty (sp17) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact460 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic44 _ _ fact377 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact461 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic44 _ _ fact378 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact462 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic44 _ _ fact379 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact463 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic44 _ _ fact380 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact464 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic12 _ _ fact382 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact465 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic44 _ _ fact383 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact466 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic44 _ _ fact385 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact467 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic12 _ _ fact387 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact468 : CompactSpace (sp7) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact469 : LocallyCompactSpace (sp7) :=
  propLogic12 _ _ fact390 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact470 : ¬(PrespectralSpace (sp7)) :=
  propLogic44 _ _ fact391 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact471 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic44 _ _ fact393 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact472 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic44 _ _ fact394 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact473 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h1037 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1037
  have _h1036 : Nonempty (sp17) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact474 : ¬(Finite (sp7)) :=
  propLogic44 _ _ fact396 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact475 : ¬(Countable (sp7)) :=
  propLogic44 _ _ fact397 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact476 : FirstCountableTopology (sp7) :=
  propLogic12 _ _ fact399 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact477 : SecondCountableTopology (sp7) :=
  propLogic12 _ _ fact401 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact478 : ¬(BaireSpace (sp7)) :=
  propLogic44 _ _ fact402 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact479 : T0Space (sp7) :=
  propLogic12 _ _ fact404 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact480 : ¬(T1Space (sp46)) :=
  propLogic56 _ _ _ Shared03.fact738 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic56 _ _ _ Shared01.fact802 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact482 : ¬(T2Space (sp46)) :=
  propLogic56 _ _ _ Shared01.fact808 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact483 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic56 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic56 _ _ _ Shared01.fact809 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact485 : ¬(Finite (sp46)) :=
  propLogic56 _ _ _ Shared01.fact799 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact486 : ¬(Countable (sp46)) :=
  propLogic56 _ _ _ Shared03.fact1112 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact487 : SecondCountableTopology (sp46) :=
  propLogic77 _ _ _ Shared03.fact723 Shared03.fact884 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact488 : TopologyByExample.TDSpace (sp63) :=
  propLogic77 _ _ _ Shared03.fact1160 Shared03.fact777 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact489 : ¬(T1Space (sp63)) :=
  propLogic61 _ _ _ Shared03.fact780 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact490 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact769 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact491 : ¬(T2Space (sp63)) :=
  propLogic61 _ _ _ Shared03.fact782 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact762 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact774 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact775 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic56 _ _ _ fact322 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact496 : ¬(TopologyByExample.ScottTopologySpace Circle) :=
  propLogic10 _ _ _ Shared03.fact1159 fact321 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (Circle)))
private theorem fact497 : ¬(TopologyByExample.ScottTopologySpace (Circle × Circle)) :=
  have _h1087 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1088 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic85 _ _ _ fact496 («conditional_rule.product-scott-transfers» (X := (Circle)) (Y := (Circle)))
private theorem fact498 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic56 _ _ _ fact497 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic56 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic56 _ _ _ fact329 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic77 _ _ _ fact12 Shared03.fact759 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : CompactSpace (sp63) :=
  propLogic77 _ _ _ Shared03.fact1148 Shared03.fact752 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : LocallyCompactSpace (sp63) :=
  propLogic77 _ _ _ fact15 Shared03.fact758 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : ¬(PrespectralSpace (sp63)) :=
  propLogic56 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact505 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic77 _ _ _ Shared03.fact1147 Shared02.fact198 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic56 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact507 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact1079 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : ¬(Finite (sp63)) :=
  propLogic61 _ _ _ Shared03.fact768 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : ¬(Countable (sp63)) :=
  propLogic56 _ _ _ Shared03.fact1153 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : FirstCountableTopology (sp63) :=
  propLogic77 _ _ _ fact340 Shared03.fact766 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact511 : SecondCountableTopology (sp63) :=
  propLogic77 _ _ _ fact428 Shared03.fact1066 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : ¬(BaireSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact745 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : T0Space (sp63) :=
  propLogic77 _ _ _ Shared03.fact1162 Shared03.fact773 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact582 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : ¬(T1Space (sp44)) :=
  propLogic46 _ _ _ Shared02.fact587 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact574 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : ¬(T2Space (sp44)) :=
  propLogic46 _ _ _ Shared02.fact589 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : TopologyByExample.DSpace (sp44) :=
  propLogic50 _ _ _ Shared03.fact1156 Shared02.fact563 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact590 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact520 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact580 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic46 _ _ _ Shared02.fact529 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact522 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact578 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact536 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact524 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact542 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact525 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic50 _ _ _ fact12 Shared02.fact559 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : CompactSpace (sp44) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared02.fact549 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : LocallyCompactSpace (sp44) :=
  propLogic50 _ _ _ fact15 Shared02.fact575 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact528 : ¬(PrespectralSpace (sp44)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic50 _ _ _ Shared03.fact1147 Shared02.fact546 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic43 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact593 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : ¬(Finite (sp44)) :=
  propLogic46 _ _ _ Shared02.fact567 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(Countable (sp44)) :=
  propLogic43 _ _ _ Shared03.fact1153 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : FirstCountableTopology (sp44) :=
  propLogic50 _ _ _ fact340 Shared02.fact572 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : SecondCountableTopology (sp44) :=
  propLogic50 _ _ _ fact428 Shared02.fact579 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(BaireSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact541 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : T0Space (sp44) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared02.fact585 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : TopologyByExample.TDSpace (sp65) :=
  propLogic77 _ _ _ Shared03.fact1160 Shared03.fact361 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact539 : T1Space (sp65) :=
  propLogic77 _ _ _ Shared03.fact1163 Shared03.fact321 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact540 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact568 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact541 : ¬(T2Space (sp65)) :=
  propLogic61 _ _ _ Shared03.fact581 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact542 : TopologyByExample.DSpace (sp65) :=
  propLogic77 _ _ _ Shared03.fact1156 Shared03.fact335 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact543 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact357 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact544 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact358 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact545 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic61 _ _ _ Shared03.fact544 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact546 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact572 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact547 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact547 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact548 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact546 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact549 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic77 _ _ _ fact12 Shared03.fact558 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact550 : CompactSpace (sp65) :=
  propLogic77 _ _ _ Shared03.fact1148 Shared03.fact552 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact551 : LocallyCompactSpace (sp65) :=
  propLogic77 _ _ _ fact15 Shared03.fact557 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact552 : ¬(PrespectralSpace (sp65)) :=
  propLogic56 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact553 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic77 _ _ _ Shared03.fact1147 Shared01.fact70 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact554 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic56 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact555 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact585 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact556 : ¬(Finite (sp65)) :=
  propLogic61 _ _ _ Shared03.fact565 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact557 : ¬(Countable (sp65)) :=
  propLogic56 _ _ _ Shared03.fact1153 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact558 : FirstCountableTopology (sp65) :=
  propLogic77 _ _ _ fact340 Shared03.fact343 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact559 : SecondCountableTopology (sp65) :=
  propLogic77 _ _ _ fact428 Shared03.fact342 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact560 : ¬(BaireSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact324 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact561 : T0Space (sp65) :=
  propLogic77 _ _ _ Shared03.fact1162 Shared03.fact365 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic44 _ _ Shared03.fact1131 («conditional_rule.open-extension-t-d» (X := (sp46)))
private theorem fact563 : ¬(T1Space (sp27)) :=
  have h1221 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1221
  have _h1220 : Nonempty (sp46) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact564 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have h1225 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1225
  have _h1224 : Nonempty (sp46) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact565 : ¬(T2Space (sp27)) :=
  have h1229 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1229
  have _h1228 : Nonempty (sp46) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact566 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic44 _ _ Shared03.fact1125 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact567 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic44 _ _ Shared03.fact1133 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact568 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic44 _ _ Shared03.fact1130 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact569 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic44 _ _ Shared03.fact1114 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact570 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic12 _ _ Shared03.fact1129 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact571 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic44 _ _ Shared03.fact1116 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact572 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic44 _ _ Shared03.fact1118 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact573 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic12 _ _ Shared03.fact1124 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact574 : CompactSpace (sp27) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact575 : LocallyCompactSpace (sp27) :=
  propLogic12 _ _ Shared03.fact1127 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact576 : ¬(PrespectralSpace (sp27)) :=
  propLogic44 _ _ Shared03.fact1123 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact577 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic12 _ _ Shared03.fact1121 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact578 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic44 _ _ fact483 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact579 : ¬(ZeroDimensionalSpace (sp27)) :=
  have h1259 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1259
  have _h1258 : Nonempty (sp46) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact580 : ¬(Finite (sp27)) :=
  propLogic44 _ _ fact485 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact581 : ¬(Countable (sp27)) :=
  propLogic44 _ _ fact486 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact582 : FirstCountableTopology (sp27) :=
  propLogic12 _ _ Shared03.fact1126 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact583 : SecondCountableTopology (sp27) :=
  propLogic12 _ _ fact487 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact584 : ¬(BaireSpace (sp27)) :=
  propLogic44 _ _ Shared03.fact1117 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact585 : T0Space (sp27) :=
  propLogic12 _ _ Shared03.fact1132 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact586 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic73 _ _ _ Shared03.fact866 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact587 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic46 _ _ _ fact586 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact588 : ¬(T1Space (sp3)) :=
  propLogic43 _ _ _ Shared03.fact780 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact589 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact769 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact590 : ¬(T2Space (sp3)) :=
  propLogic43 _ _ _ Shared03.fact782 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact591 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact762 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact592 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact774 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact593 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact775 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact594 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic73 _ _ _ Shared03.fact867 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact595 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic46 _ _ _ fact594 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact596 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic75 _ _ _ Shared03.fact892 Shared03.fact635 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact597 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic50 _ _ _ Shared03.fact1062 fact596 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact598 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic73 _ _ _ Shared03.fact870 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact599 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic46 _ _ _ fact598 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact600 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic73 _ _ _ Shared03.fact869 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact601 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic46 _ _ _ fact600 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact602 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic75 _ _ _ Shared03.fact879 Shared03.fact627 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact603 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic50 _ _ _ Shared03.fact759 fact602 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact604 : ¬(CompactSpace (sp13)) :=
  propLogic74 _ _ _ Shared03.fact625 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact605 : ¬(CompactSpace (sp3)) :=
  propLogic46 _ _ _ fact604 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact606 : LocallyCompactSpace (sp13) :=
  propLogic75 _ _ _ Shared03.fact878 Shared03.fact633 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact607 : LocallyCompactSpace (sp3) :=
  propLogic50 _ _ _ Shared03.fact758 fact606 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact608 : PrespectralSpace (sp13) :=
  propLogic75 _ _ _ Shared03.fact877 Shared03.fact626 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact609 : PrespectralSpace (sp3) :=
  propLogic50 _ _ _ Shared03.fact1046 fact608 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact610 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic74 _ _ _ Shared03.fact624 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact611 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic46 _ _ _ fact610 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact612 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic74 _ _ _ Shared03.fact634 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact613 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic46 _ _ _ fact612 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact614 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact1079 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact615 : ¬(Finite (sp3)) :=
  propLogic43 _ _ _ Shared03.fact768 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact616 : Countable TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instCountable
private theorem fact617 : Countable (sp13) :=
  propLogic75 _ _ _ fact616 Shared03.fact628 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact618 : Countable (sp3) :=
  propLogic50 _ _ _ Shared03.fact1053 fact617 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact619 : FirstCountableTopology (sp13) :=
  propLogic75 _ _ _ Shared03.fact885 Shared03.fact631 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact620 : FirstCountableTopology (sp3) :=
  propLogic50 _ _ _ Shared03.fact766 fact619 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact621 : SecondCountableTopology (sp13) :=
  propLogic75 _ _ _ Shared03.fact884 Shared03.fact636 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact622 : SecondCountableTopology (sp3) :=
  propLogic50 _ _ _ Shared03.fact1066 fact621 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact623 : ¬(BaireSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact745 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact624 : T0Space (sp13) :=
  propLogic75 _ _ _ Shared03.fact865 Shared03.fact639 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact625 : T0Space (sp3) :=
  propLogic50 _ _ _ Shared03.fact773 fact624 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact626 : TopologyByExample.TDSpace (sp61) :=
  propLogic77 _ _ _ Shared03.fact361 Shared03.fact1169 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact627 : T1Space (sp61) :=
  propLogic77 _ _ _ Shared03.fact321 Shared03.fact1165 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact628 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact568 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact629 : ¬(T2Space (sp61)) :=
  propLogic56 _ _ _ Shared03.fact581 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact630 : TopologyByExample.DSpace (sp61) :=
  propLogic77 _ _ _ Shared03.fact335 Shared03.fact1181 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact631 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact357 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact632 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact358 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact633 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic56 _ _ _ Shared03.fact544 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact634 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact572 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact635 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact547 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact636 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact546 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact637 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic77 _ _ _ Shared03.fact558 Shared03.fact1178 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact638 : CompactSpace (sp61) :=
  propLogic77 _ _ _ Shared03.fact552 Shared03.fact1175 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact639 : LocallyCompactSpace (sp61) :=
  propLogic77 _ _ _ Shared03.fact557 Shared03.fact1177 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact640 : PrespectralSpace (sp61) :=
  propLogic77 _ _ _ Shared03.fact555 Shared03.fact1176 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact641 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic61 _ _ _ Shared03.fact1174 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact642 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic61 _ _ _ Shared03.fact1184 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact643 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact585 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact644 : ¬(Finite (sp61)) :=
  propLogic56 _ _ _ Shared03.fact565 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact645 : Countable (sp61) :=
  propLogic77 _ _ _ Shared03.fact320 Shared03.fact1180 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact646 : FirstCountableTopology (sp61) :=
  propLogic77 _ _ _ Shared03.fact343 Shared03.fact1182 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact647 : SecondCountableTopology (sp61) :=
  propLogic77 _ _ _ Shared03.fact342 Shared03.fact1179 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact648 : ¬(BaireSpace (sp61)) :=
  propLogic56 _ _ _ Shared03.fact324 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact649 : T0Space (sp61) :=
  propLogic77 _ _ _ Shared03.fact365 Shared03.fact1187 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact650 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic74 _ _ _ Shared02.fact952 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact651 : ¬(T1Space (sp21)) :=
  propLogic73 _ _ _ Shared03.fact696 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact652 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic73 _ _ _ Shared03.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact653 : ¬(T2Space (sp21)) :=
  propLogic73 _ _ _ Shared03.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact654 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic74 _ _ _ Shared02.fact946 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact655 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic74 _ _ _ Shared02.fact954 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact656 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic74 _ _ _ Shared02.fact951 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact657 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic74 _ _ _ Shared02.fact937 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact658 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic75 _ _ _ Shared02.fact340 Shared02.fact949 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact659 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic74 _ _ _ Shared02.fact938 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact660 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic74 _ _ _ Shared02.fact940 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact661 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic75 _ _ _ Shared03.fact677 Shared02.fact945 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact662 : CompactSpace (sp21) :=
  propLogic75 _ _ _ Shared03.fact1042 Shared02.fact943 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact663 : LocallyCompactSpace (sp21) :=
  propLogic75 _ _ _ Shared03.fact676 Shared02.fact948 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact664 : PrespectralSpace (sp21) :=
  propLogic75 _ _ _ Shared03.fact674 Shared02.fact944 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact665 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic73 _ _ _ Shared03.fact670 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact666 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic73 _ _ _ Shared02.fact337 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact667 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic73 _ _ _ Shared03.fact703 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact668 : ¬(Finite (sp21)) :=
  propLogic73 _ _ _ Shared02.fact332 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact669 : Countable (sp51) :=
  propLogic77 _ _ _ Shared03.fact1053 fact616 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact670 : Countable (sp21) :=
  propLogic75 _ _ _ Shared03.fact692 fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact671 : FirstCountableTopology (sp21) :=
  propLogic75 _ _ _ Shared03.fact1009 Shared02.fact947 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact672 : SecondCountableTopology (sp21) :=
  propLogic75 _ _ _ Shared03.fact1067 Shared02.fact950 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact673 : ¬(BaireSpace (sp21)) :=
  propLogic74 _ _ _ Shared02.fact939 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact674 : T0Space (sp21) :=
  propLogic75 _ _ _ Shared03.fact690 Shared02.fact953 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact675 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic46 _ _ _ Shared02.fact952 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact676 : ¬(T1Space (sp20)) :=
  propLogic43 _ _ _ Shared03.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact677 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic43 _ _ _ Shared03.fact177 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact678 : ¬(T2Space (sp20)) :=
  propLogic43 _ _ _ Shared03.fact190 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact679 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic46 _ _ _ Shared02.fact946 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact680 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic46 _ _ _ Shared02.fact954 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact681 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic46 _ _ _ Shared02.fact951 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact682 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic46 _ _ _ Shared02.fact937 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact683 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic50 _ _ _ Shared03.fact182 Shared02.fact949 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact684 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic46 _ _ _ Shared02.fact938 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact685 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic46 _ _ _ Shared02.fact940 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact686 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic50 _ _ _ Shared03.fact169 Shared02.fact945 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact687 : ¬(CompactSpace (sp20)) :=
  propLogic43 _ _ _ Shared03.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact688 : LocallyCompactSpace (sp20) :=
  propLogic50 _ _ _ Shared03.fact168 Shared02.fact948 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact689 : PrespectralSpace (sp20) :=
  propLogic50 _ _ _ Shared03.fact166 Shared02.fact944 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact690 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic50 _ _ _ Shared03.fact162 Shared02.fact942 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact691 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic43 _ _ _ Shared03.fact178 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact692 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic43 _ _ _ Shared03.fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact693 : ¬(Finite (sp20)) :=
  propLogic43 _ _ _ Shared03.fact172 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact694 : Countable (sp20) :=
  propLogic50 _ _ _ Shared03.fact170 fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact695 : FirstCountableTopology (sp20) :=
  propLogic50 _ _ _ Shared03.fact173 Shared02.fact947 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact696 : SecondCountableTopology (sp20) :=
  propLogic50 _ _ _ Shared03.fact183 Shared02.fact950 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact697 : ¬(BaireSpace (sp20)) :=
  propLogic46 _ _ _ Shared02.fact939 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact698 : T0Space (sp20) :=
  propLogic50 _ _ _ Shared03.fact186 Shared02.fact953 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact699 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic44 _ _ fact675 («conditional_rule.open-extension-t-d» (X := (sp20)))
private theorem fact700 : ¬(T1Space (sp8)) :=
  have h1501 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1501
  have _h1500 : Nonempty (sp20) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact701 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have h1505 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1505
  have _h1504 : Nonempty (sp20) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact702 : ¬(T2Space (sp8)) :=
  have h1509 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1509
  have _h1508 : Nonempty (sp20) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact703 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic44 _ _ fact679 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact704 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic44 _ _ fact680 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact705 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic44 _ _ fact681 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact706 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic44 _ _ fact682 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact707 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic12 _ _ fact683 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact708 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic44 _ _ fact684 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact709 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic44 _ _ fact685 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact710 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic12 _ _ fact686 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact711 : CompactSpace (sp8) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact712 : LocallyCompactSpace (sp8) :=
  propLogic12 _ _ fact688 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact713 : PrespectralSpace (sp8) :=
  propLogic12 _ _ fact689 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact714 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic12 _ _ fact690 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact715 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic44 _ _ fact691 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact716 : ¬(ZeroDimensionalSpace (sp8)) :=
  have h1539 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1539
  have _h1538 : Nonempty (sp20) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact717 : ¬(Finite (sp8)) :=
  propLogic44 _ _ fact693 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact718 : Countable (sp8) :=
  propLogic12 _ _ fact694 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact719 : FirstCountableTopology (sp8) :=
  propLogic12 _ _ fact695 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact720 : SecondCountableTopology (sp8) :=
  propLogic12 _ _ fact696 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact721 : ¬(BaireSpace (sp8)) :=
  propLogic44 _ _ fact697 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact722 : T0Space (sp8) :=
  propLogic12 _ _ fact698 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact723 : TopologicalSpace.NoetherianSpace (sp51) :=
  propLogic77 _ _ _ Shared03.fact751 Shared03.fact876 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact724 : ¬(Finite (sp51)) :=
  propLogic56 _ _ _ Shared03.fact768 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact725 : TopologyByExample.TDSpace (sp41) :=
  propLogic50 _ _ _ Shared03.fact1160 Shared00.fact631 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact726 : T1Space (sp41) :=
  propLogic50 _ _ _ Shared03.fact1163 Shared00.fact634 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact727 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic46 _ _ _ Shared00.fact621 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact728 : ¬(T2Space (sp41)) :=
  propLogic46 _ _ _ Shared00.fact635 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact729 : TopologyByExample.DSpace (sp41) :=
  propLogic50 _ _ _ Shared03.fact1156 Shared00.fact617 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact730 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic46 _ _ _ Shared00.fact636 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact731 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic46 _ _ _ Shared00.fact629 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact732 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic46 _ _ _ Shared00.fact600 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact733 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic46 _ _ _ Shared00.fact624 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact734 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic46 _ _ _ Shared00.fact601 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact735 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic46 _ _ _ Shared00.fact604 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact736 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic50 _ _ _ fact12 Shared00.fact613 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact737 : CompactSpace (sp41) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared00.fact607 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact738 : LocallyCompactSpace (sp41) :=
  propLogic50 _ _ _ fact15 Shared00.fact622 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact739 : ¬(PrespectralSpace (sp41)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact740 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic46 _ _ _ Shared00.fact605 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact741 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic46 _ _ _ Shared00.fact623 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact742 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic46 _ _ _ Shared00.fact637 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact743 : ¬(Finite (sp41)) :=
  propLogic46 _ _ _ Shared00.fact618 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact744 : ¬(Countable (sp41)) :=
  propLogic46 _ _ _ Shared00.fact614 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact745 : ¬(FirstCountableTopology (sp41)) :=
  propLogic46 _ _ _ Shared00.fact620 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact746 : ¬(SecondCountableTopology (sp41)) :=
  propLogic46 _ _ _ Shared00.fact626 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact747 : BaireSpace (sp41) :=
  propLogic50 _ _ _ Shared03.fact1144 Shared00.fact603 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact748 : T0Space (sp41) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared00.fact633 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact749 : TopologyByExample.TDSpace (sp45) :=
  propLogic15 _ _ _ Shared02.fact985 Shared03.fact527 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact750 : ¬(T1Space (sp45)) :=
  have _h1608 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1609 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact579 («conditional_rule.product-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact751 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1612 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1613 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic69 _ _ _ Shared01.fact213 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact752 : ¬(T2Space (sp45)) :=
  have _h1616 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1617 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ Shared01.fact220 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact753 : TopologyByExample.DSpace (sp45) :=
  propLogic15 _ _ _ Shared02.fact1003 Shared03.fact496 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact754 : TopologyByExample.SoberSpace (sp45) :=
  propLogic15 _ _ _ Shared02.fact1006 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact755 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic4 _ _ fact754 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp45)))
private theorem fact756 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h1626 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1627 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact981 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h1630 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1631 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared02.fact1004 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h1634 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1635 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact987 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h1638 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1639 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact986 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact760 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic15 _ _ _ Shared02.fact999 Shared03.fact508 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact761 : ¬(CompactSpace (sp45)) :=
  have _h1644 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1645 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact992 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact762 : LocallyCompactSpace (sp45) :=
  propLogic15 _ _ _ Shared02.fact997 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact763 : PrespectralSpace (sp45) :=
  propLogic15 _ _ _ Shared02.fact998 Shared03.fact506 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact764 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h1652 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1653 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ _ _ _ Shared03.fact502 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact765 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h1656 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1657 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact521 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1660 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1661 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ Shared01.fact223 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact767 : ¬(Finite (sp45)) :=
  have _h1664 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1665 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ Shared01.fact211 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact768 : ¬(Countable (sp45)) :=
  have _h1668 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1669 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ Shared02.fact1002 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact769 : ¬(FirstCountableTopology (sp45)) :=
  have _h1672 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic19 _ _ Shared02.fact980 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact770 : ¬(SecondCountableTopology (sp45)) :=
  have _h1675 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic19 _ _ Shared02.fact1005 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact771 : BaireSpace (sp45) :=
  have _h1678 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1679 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic71 _ _ _ _ _ _ _ Shared02.fact989 Shared03.fact494 Shared03.fact498 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact772 : T0Space (sp45) :=
  propLogic15 _ _ _ Shared02.fact1007 Shared03.fact526 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact773 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic46 _ _ _ Shared01.fact485 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact774 : ¬(T1Space (sp32)) :=
  propLogic46 _ _ _ Shared01.fact489 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact775 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic46 _ _ _ Shared01.fact477 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact776 : ¬(T2Space (sp32)) :=
  propLogic46 _ _ _ Shared01.fact491 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact777 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic46 _ _ _ Shared01.fact469 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact778 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic46 _ _ _ Shared01.fact492 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact779 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic46 _ _ _ Shared01.fact483 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact780 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic46 _ _ _ Shared01.fact440 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact781 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic46 _ _ _ Shared01.fact479 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact782 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic46 _ _ _ Shared01.fact443 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact783 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic46 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact784 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic50 _ _ _ fact12 Shared01.fact464 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact785 : CompactSpace (sp32) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared01.fact457 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact786 : LocallyCompactSpace (sp32) :=
  propLogic50 _ _ _ fact15 Shared01.fact478 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact787 : ¬(PrespectralSpace (sp32)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact788 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic50 _ _ _ Shared03.fact1147 Shared01.fact454 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact789 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic43 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact790 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic46 _ _ _ Shared01.fact499 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact791 : ¬(Finite (sp32)) :=
  propLogic46 _ _ _ Shared01.fact472 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact792 : ¬(Countable (sp32)) :=
  propLogic46 _ _ _ Shared01.fact467 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact793 : ¬(FirstCountableTopology (sp32)) :=
  propLogic46 _ _ _ Shared01.fact473 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact794 : ¬(SecondCountableTopology (sp32)) :=
  propLogic46 _ _ _ Shared01.fact481 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact795 : BaireSpace (sp32) :=
  propLogic50 _ _ _ Shared03.fact1144 Shared01.fact450 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact796 : T0Space (sp32) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared01.fact487 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact797 : TopologyByExample.TDSpace (sp23) :=
  propLogic12 _ _ fact33 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact798 : ¬(T1Space (sp23)) :=
  have h1736 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1736
  have h1737 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1737
  have h1735 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1735
  have _h1734 : Nonempty (sp48) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact799 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have h1742 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1742
  have h1743 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1743
  have h1741 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1741
  have _h1740 : Nonempty (sp48) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact800 : ¬(T2Space (sp23)) :=
  have h1748 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1748
  have h1749 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1749
  have h1747 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1747
  have _h1746 : Nonempty (sp48) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact801 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic44 _ _ fact37 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact802 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic44 _ _ fact38 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact803 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic44 _ _ fact39 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact804 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic93 _ _ fact40 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact805 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic94 _ _ _ fact41 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact806 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic44 _ _ fact42 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact807 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic44 _ _ fact43 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact808 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic12 _ _ fact44 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact809 : CompactSpace (sp23) :=
  propLogic12 _ _ fact45 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact810 : LocallyCompactSpace (sp23) :=
  propLogic12 _ _ fact46 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact811 : ¬(PrespectralSpace (sp23)) :=
  propLogic44 _ _ fact47 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact812 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic12 _ _ fact48 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact813 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic44 _ _ fact49 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact814 : ¬(ZeroDimensionalSpace (sp23)) :=
  have h1780 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1780
  have h1781 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1781
  have h1779 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1779
  have _h1778 : Nonempty (sp48) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact815 : ¬(Finite (sp23)) :=
  propLogic44 _ _ fact51 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact816 : ¬(Countable (sp23)) :=
  propLogic44 _ _ fact52 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact817 : ¬(FirstCountableTopology (sp23)) :=
  propLogic44 _ _ fact53 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact818 : ¬(SecondCountableTopology (sp23)) :=
  propLogic44 _ _ fact54 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact819 : BaireSpace (sp23) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact820 : T0Space (sp23) :=
  propLogic12 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact821 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact615 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact822 : ¬(T1Space (sp49)) :=
  propLogic46 _ _ _ Shared03.fact618 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact823 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact609 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact824 : ¬(T2Space (sp49)) :=
  propLogic46 _ _ _ Shared03.fact619 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact825 : TopologyByExample.DSpace (sp49) :=
  propLogic50 _ _ _ Shared03.fact1156 Shared03.fact606 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact826 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact620 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact827 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact613 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact828 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic46 _ _ _ Shared03.fact587 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact829 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact611 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact830 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact588 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact831 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact595 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact832 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic50 _ _ _ fact12 Shared03.fact602 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact833 : CompactSpace (sp49) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared03.fact599 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact834 : LocallyCompactSpace (sp49) :=
  propLogic50 _ _ _ fact15 Shared03.fact610 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact835 : ¬(PrespectralSpace (sp49)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact836 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic50 _ _ _ Shared03.fact1147 Shared03.fact597 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact837 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic43 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact838 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic46 _ _ _ Shared03.fact621 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact839 : ¬(Finite (sp49)) :=
  propLogic46 _ _ _ Shared03.fact607 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact840 : ¬(Countable (sp49)) :=
  propLogic46 _ _ _ Shared03.fact603 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact841 : ¬(FirstCountableTopology (sp49)) :=
  propLogic46 _ _ _ Shared03.fact608 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact842 : ¬(SecondCountableTopology (sp49)) :=
  propLogic46 _ _ _ Shared03.fact612 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact843 : BaireSpace (sp49) :=
  propLogic50 _ _ _ Shared03.fact1144 Shared03.fact594 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact844 : T0Space (sp49) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared03.fact616 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact845 : TopologyByExample.TDSpace (sp66) :=
  propLogic77 _ _ _ Shared03.fact1160 Shared03.fact21 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact846 : T1Space (sp66) :=
  propLogic77 _ _ _ Shared03.fact1163 Shared03.fact2 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact847 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic61 _ _ _ Shared03.fact20 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact848 : ¬(T2Space (sp66)) :=
  propLogic61 _ _ _ Shared03.fact24 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact849 : TopologyByExample.DSpace (sp66) :=
  propLogic77 _ _ _ Shared03.fact1156 Shared03.fact3 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact850 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic61 _ _ _ Shared03.fact4 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact851 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic61 _ _ _ Shared03.fact5 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact852 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic61 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact853 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic61 _ _ _ Shared03.fact22 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact854 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic61 _ _ _ Shared03.fact7 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact855 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic61 _ _ _ Shared03.fact6 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact856 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic77 _ _ _ fact12 Shared03.fact14 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact857 : CompactSpace (sp66) :=
  propLogic77 _ _ _ Shared03.fact1148 Shared03.fact11 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact858 : LocallyCompactSpace (sp66) :=
  propLogic77 _ _ _ fact15 Shared03.fact13 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact859 : ¬(PrespectralSpace (sp66)) :=
  propLogic56 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact860 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic77 _ _ _ Shared03.fact1147 Shared03.fact10 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact861 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic56 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact862 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic61 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact863 : ¬(Finite (sp66)) :=
  propLogic61 _ _ _ Shared03.fact19 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact864 : ¬(Countable (sp66)) :=
  propLogic61 _ _ _ Shared03.fact17 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact865 : ¬(FirstCountableTopology (sp66)) :=
  propLogic61 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact866 : ¬(SecondCountableTopology (sp66)) :=
  propLogic61 _ _ _ Shared03.fact18 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact867 : BaireSpace (sp66) :=
  propLogic77 _ _ _ Shared03.fact1144 Shared03.fact8 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact868 : T0Space (sp66) :=
  propLogic77 _ _ _ Shared03.fact1162 Shared03.fact23 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact869 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic61 _ _ _ Shared03.fact614 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact870 : ¬(T1Space (sp64)) :=
  propLogic61 _ _ _ Shared03.fact617 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic61 _ _ _ Shared02.fact733 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact872 : ¬(T2Space (sp64)) :=
  propLogic61 _ _ _ Shared02.fact743 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact873 : TopologyByExample.DSpace (sp64) :=
  propLogic77 _ _ _ Shared03.fact1156 Shared03.fact605 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact874 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic77 _ _ _ Shared03.fact1164 Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact875 : TopologyByExample.SoberSpace (sp64) :=
  propLogic77 _ _ _ Shared03.fact1158 Shared03.fact592 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact876 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic61 _ _ _ Shared01.fact439 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact877 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic61 _ _ _ Shared01.fact553 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic61 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact879 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic61 _ _ _ Shared01.fact441 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact880 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic77 _ _ _ fact12 Shared03.fact601 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact881 : CompactSpace (sp64) :=
  propLogic77 _ _ _ Shared03.fact1148 Shared03.fact598 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact882 : LocallyCompactSpace (sp64) :=
  propLogic77 _ _ _ fact15 Shared03.fact591 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact883 : ¬(PrespectralSpace (sp64)) :=
  propLogic56 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact884 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic77 _ _ _ Shared03.fact1147 Shared01.fact811 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic56 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic61 _ _ _ Shared01.fact816 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact887 : ¬(Finite (sp64)) :=
  propLogic61 _ _ _ Shared02.fact732 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact888 : ¬(Countable (sp64)) :=
  propLogic61 _ _ _ Shared02.fact725 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact889 : ¬(FirstCountableTopology (sp64)) :=
  propLogic61 _ _ _ Shared03.fact681 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact890 : ¬(SecondCountableTopology (sp64)) :=
  propLogic61 _ _ _ Shared01.fact518 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact891 : BaireSpace (sp64) :=
  propLogic77 _ _ _ Shared03.fact1144 Shared01.fact810 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact892 : T0Space (sp64) :=
  propLogic77 _ _ _ Shared03.fact1162 Shared03.fact604 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact893 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic44 _ _ fact105 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact894 : ¬(T1Space (sp6)) :=
  have h1943 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1943
  have _h1942 : Nonempty (sp22) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp22)))
private theorem fact895 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have h1947 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1947
  have _h1946 : Nonempty (sp22) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp22)))
private theorem fact896 : ¬(T2Space (sp6)) :=
  have h1951 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1951
  have _h1950 : Nonempty (sp22) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp22)))
private theorem fact897 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic44 _ _ fact109 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact898 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic44 _ _ fact110 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact899 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic44 _ _ fact111 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact900 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic93 _ _ fact112 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact901 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic94 _ _ _ fact113 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact902 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic44 _ _ fact114 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact903 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic44 _ _ fact115 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact904 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic44 _ _ fact116 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact905 : ¬(CompactSpace (sp6)) :=
  propLogic44 _ _ fact117 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact906 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic44 _ _ fact118 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact907 : ¬(PrespectralSpace (sp6)) :=
  propLogic44 _ _ fact119 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact908 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic44 _ _ fact120 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact909 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic44 _ _ fact121 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact910 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h1981 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1981
  have _h1980 : Nonempty (sp22) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact911 : ¬(Finite (sp6)) :=
  propLogic44 _ _ fact123 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact912 : Countable (sp6) :=
  propLogic12 _ _ fact124 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact913 : ¬(FirstCountableTopology (sp6)) :=
  propLogic44 _ _ fact125 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact914 : ¬(SecondCountableTopology (sp6)) :=
  propLogic44 _ _ fact126 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact915 : BaireSpace (sp6) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact916 : T0Space (sp6) :=
  propLogic12 _ _ fact128 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact917 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic44 _ _ fact129 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact918 : ¬(T1Space (sp26)) :=
  have h1999 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h1999
  have h2000 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2000
  have _h1998 : Nonempty (sp53) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have h2004 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h2004
  have h2005 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2005
  have _h2003 : Nonempty (sp53) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact920 : ¬(T2Space (sp26)) :=
  have h2009 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h2009
  have h2010 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2010
  have _h2008 : Nonempty (sp53) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact921 : TopologyByExample.DSpace (sp26) :=
  propLogic12 _ _ fact133 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact922 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic44 _ _ fact134 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact923 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic44 _ _ fact135 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact924 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic93 _ _ fact136 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact925 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic94 _ _ _ fact137 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact926 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic44 _ _ fact138 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact927 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic44 _ _ fact139 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact928 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic44 _ _ fact140 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact929 : ¬(CompactSpace (sp26)) :=
  propLogic44 _ _ fact141 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact930 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic44 _ _ fact142 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact931 : ¬(PrespectralSpace (sp26)) :=
  propLogic44 _ _ fact143 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact932 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic44 _ _ fact144 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact933 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic44 _ _ fact145 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact934 : ¬(ZeroDimensionalSpace (sp26)) :=
  have h2040 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h2040
  have h2041 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2041
  have _h2039 : Nonempty (sp53) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact935 : ¬(Finite (sp26)) :=
  propLogic44 _ _ fact147 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact936 : Countable (sp26) :=
  propLogic12 _ _ fact148 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact937 : ¬(FirstCountableTopology (sp26)) :=
  propLogic44 _ _ fact149 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact938 : ¬(SecondCountableTopology (sp26)) :=
  propLogic44 _ _ fact150 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact939 : BaireSpace (sp26) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact940 : T0Space (sp26) :=
  propLogic12 _ _ fact152 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact941 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic20 _ _ fact179 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact942 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic20 _ _ fact183 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact943 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact942 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact944 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic20 _ _ fact194 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact945 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact944 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact946 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact947 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have h2071 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2071
  have _h2070 : Nonempty (sp22) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp22)))
private theorem fact948 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic19 _ _ fact947 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact949 : ¬(T2Space (sp0)) :=
  propLogic28 _ _ _ fact946 fact948 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact950 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic20 _ _ fact184 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact951 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic20 _ _ fact185 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact952 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic19 _ _ fact186 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact953 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic95 _ _ _ fact187 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic20 _ _ fact188 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic20 _ _ fact189 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact956 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic20 _ _ fact190 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact957 : CompactSpace (sp0) :=
  propLogic22 _ _ fact191 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact958 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic20 _ _ fact192 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact959 : ¬(PrespectralSpace (sp0)) :=
  propLogic20 _ _ fact193 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact960 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic20 _ _ fact195 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact961 : LocallyPathConnectedSpace (sp0) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp9)))
private theorem fact962 : LocallyConnectedSpace (sp0) :=
  propLogic3 _ _ fact961 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact963 : CountablyCompactSpace (sp9) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp22)))
private theorem fact964 : CountablyCompactSpace (sp0) :=
  propLogic22 _ _ fact963 («conditional_rule.closed-extension-countably-compact» (X := (sp9)))
private theorem fact965 : ¬(FirstCountableTopology (sp0)) :=
  propLogic20 _ _ fact199 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact966 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic31 _ _ _ fact964 fact965 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact967 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic31 _ _ _ fact962 fact966 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact968 : ¬(Finite (sp0)) :=
  propLogic20 _ _ fact197 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact969 : Countable (sp0) :=
  propLogic22 _ _ fact198 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact970 : ¬(SecondCountableTopology (sp0)) :=
  propLogic20 _ _ fact200 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact971 : BaireSpace (sp0) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact972 : T0Space (sp0) :=
  propLogic22 _ _ fact202 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact973 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic20 _ _ fact203 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact974 : ¬(T1Space (sp10)) :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp10)))
private theorem fact975 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic20 _ _ fact218 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact976 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic1 _ _ fact975 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact977 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp30)))
private theorem fact978 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp30)) :=
  have h2135 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h2135
  have h2136 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2136
  have _h2134 : Nonempty (sp53) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp53)))
private theorem fact979 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic19 _ _ fact978 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp30)))
private theorem fact980 : ¬(T2Space (sp10)) :=
  propLogic28 _ _ _ fact977 fact979 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact981 : TopologyByExample.DSpace (sp10) :=
  propLogic22 _ _ fact207 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact982 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic20 _ _ fact208 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact983 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic20 _ _ fact209 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact984 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic19 _ _ fact210 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact985 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic95 _ _ _ fact211 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact986 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic20 _ _ fact212 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact987 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic20 _ _ fact213 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact988 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic20 _ _ fact214 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact989 : CompactSpace (sp10) :=
  propLogic22 _ _ fact215 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact990 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic20 _ _ fact216 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact991 : ¬(PrespectralSpace (sp10)) :=
  propLogic20 _ _ fact217 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact992 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic20 _ _ fact219 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact993 : LocallyPathConnectedSpace (sp10) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp30)))
private theorem fact994 : LocallyConnectedSpace (sp10) :=
  propLogic3 _ _ fact993 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp10)))
private theorem fact995 : CountablyCompactSpace (sp30) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp53)))
private theorem fact996 : CountablyCompactSpace (sp10) :=
  propLogic22 _ _ fact995 («conditional_rule.closed-extension-countably-compact» (X := (sp30)))
private theorem fact997 : ¬(FirstCountableTopology (sp10)) :=
  propLogic20 _ _ fact223 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact998 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic31 _ _ _ fact996 fact997 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp10)))
private theorem fact999 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic31 _ _ _ fact994 fact998 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp10)))
private theorem fact1000 : ¬(Finite (sp10)) :=
  propLogic20 _ _ fact221 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1001 : Countable (sp10) :=
  propLogic22 _ _ fact222 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1002 : ¬(SecondCountableTopology (sp10)) :=
  propLogic20 _ _ fact224 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1003 : BaireSpace (sp10) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1004 : T0Space (sp10) :=
  propLogic22 _ _ fact226 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1005 : TopologyByExample.TDSpace (sp19) :=
  propLogic50 _ _ _ Shared03.fact1160 Shared03.fact481 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1006 : ¬(T1Space (sp19)) :=
  propLogic46 _ _ _ Shared03.fact484 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1007 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic46 _ _ _ Shared03.fact469 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1008 : ¬(T2Space (sp19)) :=
  propLogic46 _ _ _ Shared03.fact486 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1009 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic46 _ _ _ Shared03.fact464 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1010 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic46 _ _ _ Shared03.fact487 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1011 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic46 _ _ _ Shared03.fact479 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1012 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic46 _ _ _ Shared03.fact441 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1013 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic46 _ _ _ Shared03.fact472 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1014 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic46 _ _ _ Shared03.fact442 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1015 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic46 _ _ _ Shared03.fact449 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1016 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic50 _ _ _ fact12 Shared03.fact461 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1017 : CompactSpace (sp19) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared03.fact453 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1018 : LocallyCompactSpace (sp19) :=
  propLogic50 _ _ _ fact15 Shared03.fact470 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1019 : ¬(PrespectralSpace (sp19)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1020 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic46 _ _ _ Shared03.fact450 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1021 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic46 _ _ _ Shared03.fact471 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1022 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic46 _ _ _ Shared03.fact488 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1023 : ¬(Finite (sp19)) :=
  propLogic46 _ _ _ Shared03.fact465 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1024 : ¬(Countable (sp19)) :=
  propLogic46 _ _ _ Shared03.fact462 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1025 : FirstCountableTopology (sp19) :=
  propLogic50 _ _ _ fact340 Shared03.fact467 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1026 : ¬(SecondCountableTopology (sp19)) :=
  propLogic46 _ _ _ Shared03.fact475 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1027 : BaireSpace (sp19) :=
  propLogic50 _ _ _ Shared03.fact1144 Shared03.fact448 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1028 : T0Space (sp19) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared03.fact482 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1029 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic73 _ _ _ Shared03.fact866 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1030 : ¬(T1Space (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1026 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1031 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1012 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1032 : ¬(T2Space (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1027 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1033 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1007 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1034 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1028 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1035 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1023 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1036 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic73 _ _ _ Shared03.fact867 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1037 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic75 _ _ _ Shared03.fact892 Shared03.fact1020 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1038 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic73 _ _ _ Shared03.fact870 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1039 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic73 _ _ _ Shared03.fact869 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1040 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic75 _ _ _ Shared03.fact879 Shared03.fact1004 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1041 : ¬(CompactSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact998 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1042 : LocallyCompactSpace (sp5) :=
  propLogic75 _ _ _ Shared03.fact878 Shared03.fact1014 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1043 : PrespectralSpace (sp5) :=
  propLogic75 _ _ _ Shared03.fact877 Shared03.fact1002 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1044 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact996 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1045 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1016 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1046 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1029 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1047 : ¬(Finite (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1008 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1048 : ¬(Countable (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1006 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1049 : FirstCountableTopology (sp5) :=
  propLogic75 _ _ _ Shared03.fact885 Shared03.fact1011 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1050 : ¬(SecondCountableTopology (sp5)) :=
  propLogic74 _ _ _ Shared03.fact1022 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1051 : BaireSpace (sp5) :=
  propLogic75 _ _ _ Shared03.fact872 Shared03.fact994 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1052 : T0Space (sp5) :=
  propLogic75 _ _ _ Shared03.fact865 Shared03.fact1025 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1053 : ¬(T1Space (sp33)) :=
  propLogic74 _ _ _ Shared00.fact774 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1054 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic74 _ _ _ Shared00.fact752 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1055 : ¬(T2Space (sp33)) :=
  propLogic74 _ _ _ Shared00.fact776 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1056 : TopologyByExample.DSpace (sp33) :=
  propLogic75 _ _ _ Shared00.fact1083 Shared03.fact1018 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1057 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic75 _ _ _ Shared02.fact505 Shared00.fact777 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1058 : TopologyByExample.SoberSpace (sp33) :=
  propLogic75 _ _ _ Shared02.fact504 Shared00.fact762 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1059 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic74 _ _ _ Shared00.fact781 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1060 : ¬(Finite (sp33)) :=
  propLogic74 _ _ _ Shared00.fact747 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1061 : BaireSpace (sp33) :=
  propLogic75 _ _ _ Shared03.fact872 Shared03.fact993 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1062 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact510 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1063 : ¬(T1Space (sp29)) :=
  propLogic46 _ _ _ Shared00.fact513 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1064 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact503 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1065 : ¬(T2Space (sp29)) :=
  propLogic46 _ _ _ Shared00.fact515 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1066 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact494 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1067 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact516 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1068 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact509 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1069 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic46 _ _ _ Shared00.fact472 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1070 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact505 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1071 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic43 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1072 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic43 _ _ _ fact329 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1073 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic50 _ _ _ fact12 Shared00.fact489 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1074 : CompactSpace (sp29) :=
  propLogic50 _ _ _ Shared03.fact1148 Shared00.fact484 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1075 : LocallyCompactSpace (sp29) :=
  propLogic50 _ _ _ fact15 Shared00.fact504 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1076 : ¬(PrespectralSpace (sp29)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1077 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic50 _ _ _ Shared03.fact1147 Shared00.fact482 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1078 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic43 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1079 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact523 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1080 : ¬(Finite (sp29)) :=
  propLogic46 _ _ _ Shared00.fact497 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1081 : ¬(Countable (sp29)) :=
  propLogic46 _ _ _ Shared00.fact492 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1082 : FirstCountableTopology (sp29) :=
  propLogic50 _ _ _ fact340 Shared00.fact499 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1083 : ¬(SecondCountableTopology (sp29)) :=
  propLogic46 _ _ _ Shared00.fact507 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1084 : BaireSpace (sp29) :=
  propLogic50 _ _ _ Shared03.fact1144 Shared00.fact477 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1085 : T0Space (sp29) :=
  propLogic50 _ _ _ Shared03.fact1162 Shared00.fact511 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1086 : TopologyByExample.TDSpace (sp56) :=
  propLogic77 _ _ _ Shared03.fact1160 Shared03.fact480 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1087 : ¬(T1Space (sp56)) :=
  propLogic61 _ _ _ Shared03.fact483 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact518 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1089 : ¬(T2Space (sp56)) :=
  propLogic61 _ _ _ Shared03.fact531 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1090 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact463 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1091 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact477 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1092 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact478 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1093 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic56 _ _ _ fact322 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1094 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact513 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic56 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1096 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic56 _ _ _ fact329 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1097 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic77 _ _ _ fact12 Shared03.fact459 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1098 : CompactSpace (sp56) :=
  propLogic77 _ _ _ Shared03.fact1148 Shared03.fact451 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1099 : LocallyCompactSpace (sp56) :=
  propLogic77 _ _ _ fact15 Shared03.fact458 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1100 : ¬(PrespectralSpace (sp56)) :=
  propLogic56 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1101 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic77 _ _ _ Shared03.fact1147 Shared02.fact18 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1102 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic56 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1103 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact539 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1104 : ¬(Finite (sp56)) :=
  propLogic61 _ _ _ Shared03.fact514 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1105 : ¬(Countable (sp56)) :=
  propLogic61 _ _ _ Shared03.fact510 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1106 : FirstCountableTopology (sp56) :=
  propLogic77 _ _ _ fact340 Shared03.fact466 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1107 : ¬(SecondCountableTopology (sp56)) :=
  propLogic61 _ _ _ Shared03.fact474 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1108 : BaireSpace (sp56) :=
  propLogic77 _ _ _ Shared03.fact1144 Shared03.fact443 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1109 : T0Space (sp56) :=
  propLogic77 _ _ _ Shared03.fact1162 Shared03.fact476 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1110 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic74 _ _ _ Shared01.fact1020 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1111 : ¬(T1Space (sp25)) :=
  propLogic74 _ _ _ Shared01.fact1022 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1112 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic74 _ _ _ Shared01.fact1014 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1113 : ¬(T2Space (sp25)) :=
  propLogic74 _ _ _ Shared01.fact1023 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1114 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic74 _ _ _ Shared01.fact1009 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1115 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic74 _ _ _ Shared01.fact1024 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1116 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic74 _ _ _ Shared01.fact1019 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1117 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic74 _ _ _ Shared01.fact992 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1118 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact849 Shared01.fact1017 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1119 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic74 _ _ _ Shared01.fact995 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1120 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic74 _ _ _ Shared01.fact998 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1121 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact826 Shared01.fact1008 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1122 : ¬(CompactSpace (sp25)) :=
  propLogic73 _ _ _ Shared03.fact820 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1123 : LocallyCompactSpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact825 Shared01.fact1015 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1124 : PrespectralSpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact1000 Shared01.fact1005 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1125 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic75 _ _ _ Shared02.fact54 Shared01.fact1001 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1126 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic73 _ _ _ Shared03.fact839 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1127 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic74 _ _ _ Shared01.fact1025 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1128 : ¬(Finite (sp25)) :=
  propLogic73 _ _ _ Shared03.fact819 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1129 : ¬(Countable (sp25)) :=
  propLogic73 _ _ _ Shared03.fact830 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1130 : FirstCountableTopology (sp25) :=
  propLogic75 _ _ _ Shared03.fact883 Shared01.fact1013 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1131 : ¬(SecondCountableTopology (sp25)) :=
  propLogic73 _ _ _ Shared03.fact853 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1132 : BaireSpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact817 Shared01.fact997 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1133 : T0Space (sp25) :=
  propLogic75 _ _ _ Shared03.fact856 Shared01.fact1021 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1134 : TopologyByExample.DSpace (sp57) :=
  propLogic50 _ _ _ Shared03.fact848 Shared00.fact1083 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1135 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic50 _ _ _ Shared03.fact992 Shared02.fact505 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1136 : TopologyByExample.SoberSpace (sp57) :=
  propLogic50 _ _ _ Shared02.fact70 Shared02.fact504 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1137 : PrespectralSpace (sp57) :=
  propLogic50 _ _ _ Shared03.fact1000 Shared03.fact877 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1138 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic50 _ _ _ Shared02.fact54 Shared03.fact1120 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1139 : ¬(T1Space (sp35)) :=
  have h2458 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2459 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2458
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2459
  have _h2457 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2458
    let h_nonempty := h2459
    exact (inferInstance))
  have _h2460 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact483 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1140 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have h2464 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2465 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2464
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2465
  have _h2463 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2464
    let h_nonempty := h2465
    exact (inferInstance))
  have _h2466 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact518 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1141 : ¬(T2Space (sp35)) :=
  have h2470 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2471 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2470
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2471
  have _h2469 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2470
    let h_nonempty := h2471
    exact (inferInstance))
  have _h2472 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact531 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1142 : ¬(ZeroDimensionalSpace (sp35)) :=
  have h2476 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2477 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2476
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2477
  have _h2475 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2476
    let h_nonempty := h2477
    exact (inferInstance))
  have _h2478 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact539 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1143 : ¬(Finite (sp35)) :=
  have h2482 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2483 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2482
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2483
  have _h2481 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2482
    let h_nonempty := h2483
    exact (inferInstance))
  have _h2484 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact514 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1144 : ¬(Countable (sp35)) :=
  have h2488 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2489 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2488
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2489
  have _h2487 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2488
    let h_nonempty := h2489
    exact (inferInstance))
  have _h2490 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact510 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1145 : ¬(SecondCountableTopology (sp35)) :=
  have _h2493 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic19 _ _ Shared03.fact474 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1146 : TopologyByExample.TDSpace (sp16) :=
  propLogic12 _ _ fact432 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1147 : ¬(T1Space (sp16)) :=
  have h2500 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2500
  have h2501 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2501
  have h2499 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2499
  have _h2498 : Nonempty (sp40) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1148 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have h2506 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2506
  have h2507 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2507
  have h2505 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2505
  have _h2504 : Nonempty (sp40) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1149 : ¬(T2Space (sp16)) :=
  have h2512 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2512
  have h2513 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2513
  have h2511 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2511
  have _h2510 : Nonempty (sp40) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1150 : TopologyByExample.DSpace (sp16) :=
  propLogic12 _ _ fact436 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1151 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic44 _ _ fact437 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1152 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic44 _ _ fact438 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1153 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic93 _ _ fact439 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1154 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic94 _ _ _ fact440 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1155 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic44 _ _ fact441 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1156 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic44 _ _ fact442 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1157 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic12 _ _ fact443 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1158 : CompactSpace (sp16) :=
  propLogic12 _ _ fact444 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1159 : LocallyCompactSpace (sp16) :=
  propLogic12 _ _ fact445 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1160 : ¬(PrespectralSpace (sp16)) :=
  propLogic44 _ _ fact446 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1161 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic44 _ _ fact447 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1162 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic44 _ _ fact448 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1163 : ¬(ZeroDimensionalSpace (sp16)) :=
  have h2544 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2544
  have h2545 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2545
  have h2543 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2543
  have _h2542 : Nonempty (sp40) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1164 : ¬(Finite (sp16)) :=
  propLogic44 _ _ fact450 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1165 : ¬(Countable (sp16)) :=
  propLogic44 _ _ fact451 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1166 : FirstCountableTopology (sp16) :=
  propLogic12 _ _ fact452 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1167 : SecondCountableTopology (sp16) :=
  propLogic12 _ _ fact453 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1168 : BaireSpace (sp16) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1169 : T0Space (sp16) :=
  propLogic12 _ _ fact455 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1170 : TopologyByExample.TDSpace (sp60) :=
  propLogic77 _ _ _ Shared03.fact1160 Shared03.fact660 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1171 : ¬(T1Space (sp60)) :=
  propLogic61 _ _ _ Shared03.fact663 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1172 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic61 _ _ _ Shared03.fact836 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1173 : ¬(T2Space (sp60)) :=
  propLogic61 _ _ _ Shared03.fact859 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1174 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic61 _ _ _ Shared03.fact647 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1175 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic61 _ _ _ Shared03.fact657 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1176 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic61 _ _ _ Shared03.fact658 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1177 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic56 _ _ _ fact322 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1178 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic56 _ _ _ fact497 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1179 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic56 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1180 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic56 _ _ _ fact329 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1181 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic77 _ _ _ fact12 Shared03.fact828 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1182 : CompactSpace (sp60) :=
  propLogic77 _ _ _ Shared03.fact1148 Shared02.fact963 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1183 : LocallyCompactSpace (sp60) :=
  propLogic77 _ _ _ fact15 Shared03.fact827 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1184 : ¬(PrespectralSpace (sp60)) :=
  propLogic56 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1185 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic77 _ _ _ Shared03.fact1147 Shared03.fact966 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1186 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic56 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1187 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic61 _ _ _ Shared03.fact863 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1188 : ¬(Finite (sp60)) :=
  propLogic61 _ _ _ Shared03.fact835 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1189 : ¬(Countable (sp60)) :=
  propLogic56 _ _ _ Shared03.fact1153 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1190 : FirstCountableTopology (sp60) :=
  propLogic77 _ _ _ fact340 Shared03.fact650 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1191 : SecondCountableTopology (sp60) :=
  propLogic77 _ _ _ fact428 Shared03.fact654 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1192 : BaireSpace (sp60) :=
  propLogic77 _ _ _ Shared03.fact1144 Shared03.fact644 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1193 : T0Space (sp60) :=
  propLogic77 _ _ _ Shared03.fact1162 Shared03.fact656 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1194 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic44 _ _ fact514 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1195 : ¬(T1Space (sp18)) :=
  have h2612 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2612
  have h2613 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2613
  have h2611 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2611
  have _h2610 : Nonempty (sp44) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1196 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h2618 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2618
  have h2619 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2619
  have h2617 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2617
  have _h2616 : Nonempty (sp44) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1197 : ¬(T2Space (sp18)) :=
  have h2624 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2624
  have h2625 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2625
  have h2623 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2623
  have _h2622 : Nonempty (sp44) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1198 : TopologyByExample.DSpace (sp18) :=
  propLogic12 _ _ fact518 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1199 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic44 _ _ fact519 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1200 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic44 _ _ fact520 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1201 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic93 _ _ fact521 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1202 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic94 _ _ _ fact522 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1203 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic44 _ _ fact523 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1204 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic44 _ _ fact524 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1205 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic12 _ _ fact525 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1206 : CompactSpace (sp18) :=
  propLogic12 _ _ fact526 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1207 : LocallyCompactSpace (sp18) :=
  propLogic12 _ _ fact527 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1208 : ¬(PrespectralSpace (sp18)) :=
  propLogic44 _ _ fact528 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1209 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic12 _ _ fact529 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic44 _ _ fact530 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1211 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h2656 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2656
  have h2657 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2657
  have h2655 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2655
  have _h2654 : Nonempty (sp44) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1212 : ¬(Finite (sp18)) :=
  propLogic44 _ _ fact532 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1213 : ¬(Countable (sp18)) :=
  propLogic44 _ _ fact533 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1214 : FirstCountableTopology (sp18) :=
  propLogic12 _ _ fact534 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1215 : SecondCountableTopology (sp18) :=
  propLogic12 _ _ fact535 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1216 : BaireSpace (sp18) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1217 : T0Space (sp18) :=
  propLogic12 _ _ fact537 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1218 : TopologyByExample.TDSpace (sp54) :=
  propLogic12 _ _ fact538 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1219 : ¬(T1Space (sp54)) :=
  have h2676 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2676
  have h2677 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2677
  have h2675 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2675
  have _h2674 : Nonempty (sp65) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1220 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have h2682 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2682
  have h2683 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2683
  have h2681 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2681
  have _h2680 : Nonempty (sp65) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1221 : ¬(T2Space (sp54)) :=
  have h2688 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2688
  have h2689 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2689
  have h2687 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2687
  have _h2686 : Nonempty (sp65) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1222 : TopologyByExample.DSpace (sp54) :=
  propLogic12 _ _ fact542 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1223 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic44 _ _ fact543 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1224 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic44 _ _ fact544 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1225 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic93 _ _ fact545 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1226 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic94 _ _ _ fact546 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1227 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic44 _ _ fact547 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1228 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic44 _ _ fact548 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1229 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic12 _ _ fact549 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1230 : CompactSpace (sp54) :=
  propLogic12 _ _ fact550 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1231 : LocallyCompactSpace (sp54) :=
  propLogic12 _ _ fact551 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1232 : ¬(PrespectralSpace (sp54)) :=
  propLogic44 _ _ fact552 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1233 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic12 _ _ fact553 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1234 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic44 _ _ fact554 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1235 : ¬(ZeroDimensionalSpace (sp54)) :=
  have h2720 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2720
  have h2721 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2721
  have h2719 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2719
  have _h2718 : Nonempty (sp65) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1236 : ¬(Finite (sp54)) :=
  propLogic44 _ _ fact556 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1237 : ¬(Countable (sp54)) :=
  propLogic44 _ _ fact557 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1238 : FirstCountableTopology (sp54) :=
  propLogic12 _ _ fact558 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1239 : SecondCountableTopology (sp54) :=
  propLogic12 _ _ fact559 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1240 : BaireSpace (sp54) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1241 : T0Space (sp54) :=
  propLogic12 _ _ fact561 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1242 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic61 _ _ _ Shared03.fact979 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1243 : ¬(T1Space (sp62)) :=
  propLogic61 _ _ _ Shared03.fact983 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1244 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic61 _ _ _ Shared03.fact975 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1245 : ¬(T2Space (sp62)) :=
  propLogic61 _ _ _ Shared03.fact985 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1246 : TopologyByExample.DSpace (sp62) :=
  propLogic77 _ _ _ Shared03.fact1156 Shared03.fact959 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1247 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic77 _ _ _ Shared03.fact1164 Shared03.fact961 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1248 : TopologyByExample.SoberSpace (sp62) :=
  propLogic77 _ _ _ Shared03.fact1158 Shared03.fact960 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1249 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic61 _ _ _ Shared03.fact1030 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1250 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic56 _ _ _ fact497 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1251 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic56 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1252 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic56 _ _ _ fact329 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1253 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic77 _ _ _ fact12 Shared03.fact1050 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1254 : CompactSpace (sp62) :=
  propLogic77 _ _ _ Shared03.fact1148 Shared03.fact1043 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1255 : LocallyCompactSpace (sp62) :=
  propLogic77 _ _ _ fact15 Shared03.fact958 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1256 : ¬(PrespectralSpace (sp62)) :=
  propLogic56 _ _ _ fact19 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1257 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic77 _ _ _ Shared03.fact1147 Shared03.fact965 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1258 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic56 _ _ _ fact24 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1259 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic61 _ _ _ Shared03.fact989 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1260 : ¬(Finite (sp62)) :=
  propLogic61 _ _ _ Shared03.fact974 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1261 : ¬(Countable (sp62)) :=
  propLogic56 _ _ _ Shared03.fact1153 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1262 : FirstCountableTopology (sp62) :=
  propLogic77 _ _ _ fact340 Shared03.fact972 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1263 : SecondCountableTopology (sp62) :=
  propLogic77 _ _ _ fact428 Shared03.fact971 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1264 : BaireSpace (sp62) :=
  propLogic77 _ _ _ Shared03.fact1144 Shared03.fact962 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1265 : T0Space (sp62) :=
  propLogic77 _ _ _ Shared03.fact1162 Shared03.fact981 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1266 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h2784 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h2785 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic82 _ _ fact17 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact1267 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
private theorem fact1268 : ¬(Finite (Circle × Circle)) :=
  have _h2788 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h2789 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic82 _ _ fact1267 («conditional_rule.product-finite» (X := (Circle)) (Y := (Circle)))
private theorem fact1269 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic46 _ _ _ Shared01.fact738 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : ¬(T1Space (sp24)) :=
  propLogic43 _ _ _ Shared03.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic43 _ _ _ Shared03.fact177 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(T2Space (sp24)) :=
  propLogic43 _ _ _ Shared03.fact190 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : TopologyByExample.DSpace (sp24) :=
  propLogic50 _ _ _ Shared03.fact171 Shared01.fact727 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic50 _ _ _ Shared03.fact191 Shared01.fact741 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : TopologyByExample.SoberSpace (sp24) :=
  propLogic50 _ _ _ Shared03.fact184 Shared01.fact737 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic46 _ _ _ Shared01.fact703 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic46 _ _ _ Shared01.fact734 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic46 _ _ _ Shared01.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic46 _ _ _ Shared01.fact715 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic50 _ _ _ Shared03.fact169 Shared01.fact722 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : ¬(CompactSpace (sp24)) :=
  propLogic43 _ _ _ Shared03.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : LocallyCompactSpace (sp24) :=
  propLogic50 _ _ _ Shared03.fact168 Shared01.fact732 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : PrespectralSpace (sp24) :=
  propLogic50 _ _ _ Shared03.fact166 Shared01.fact719 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic46 _ _ _ Shared01.fact717 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1285 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic43 _ _ _ Shared03.fact178 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1286 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic43 _ _ _ Shared03.fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : ¬(Finite (sp24)) :=
  propLogic43 _ _ _ Shared03.fact172 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1288 : Countable (sp24) :=
  propLogic50 _ _ _ Shared03.fact170 Shared01.fact725 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1289 : FirstCountableTopology (sp24) :=
  propLogic50 _ _ _ Shared03.fact173 Shared01.fact731 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1290 : SecondCountableTopology (sp24) :=
  propLogic50 _ _ _ Shared03.fact183 Shared01.fact735 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1291 : BaireSpace (sp24) :=
  propLogic50 _ _ _ Shared03.fact159 Shared01.fact714 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1292 : T0Space (sp24) :=
  propLogic50 _ _ _ Shared03.fact186 Shared01.fact740 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : TopologyByExample.TDSpace (sp55) :=
  propLogic77 _ _ _ Shared03.fact187 Shared03.fact1169 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1294 : ¬(T1Space (sp55)) :=
  propLogic56 _ _ _ Shared03.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic56 _ _ _ Shared03.fact177 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1296 : ¬(T2Space (sp55)) :=
  propLogic56 _ _ _ Shared03.fact190 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1297 : TopologyByExample.DSpace (sp55) :=
  propLogic77 _ _ _ Shared03.fact171 Shared03.fact1181 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1298 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic77 _ _ _ Shared03.fact191 Shared03.fact1190 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1299 : TopologyByExample.SoberSpace (sp55) :=
  propLogic77 _ _ _ Shared03.fact184 Shared03.fact1186 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic61 _ _ _ Shared03.fact1168 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact1185 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact1171 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact1170 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic77 _ _ _ Shared03.fact169 Shared03.fact1178 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1305 : ¬(CompactSpace (sp55)) :=
  propLogic56 _ _ _ Shared03.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1306 : LocallyCompactSpace (sp55) :=
  propLogic77 _ _ _ Shared03.fact168 Shared03.fact1177 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1307 : PrespectralSpace (sp55) :=
  propLogic77 _ _ _ Shared03.fact166 Shared03.fact1176 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1308 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact1174 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1309 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic56 _ _ _ Shared03.fact178 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic56 _ _ _ Shared03.fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1311 : ¬(Finite (sp55)) :=
  propLogic56 _ _ _ Shared03.fact172 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1312 : Countable (sp55) :=
  propLogic77 _ _ _ Shared03.fact170 Shared03.fact1180 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1313 : FirstCountableTopology (sp55) :=
  propLogic77 _ _ _ Shared03.fact173 Shared03.fact1182 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1314 : SecondCountableTopology (sp55) :=
  propLogic77 _ _ _ Shared03.fact183 Shared03.fact1179 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1315 : BaireSpace (sp55) :=
  propLogic77 _ _ _ Shared03.fact159 Shared03.fact1173 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1316 : T0Space (sp55) :=
  propLogic77 _ _ _ Shared03.fact186 Shared03.fact1187 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1317 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic73 _ _ _ Shared03.fact866 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1318 : ¬(T1Space (sp2)) :=
  propLogic74 _ _ _ Shared00.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic74 _ _ _ Shared00.fact1032 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1320 : ¬(T2Space (sp2)) :=
  propLogic74 _ _ _ Shared00.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1321 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic74 _ _ _ Shared00.fact1023 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1322 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic74 _ _ _ Shared00.fact1061 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1323 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic74 _ _ _ Shared00.fact1053 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1324 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic73 _ _ _ Shared03.fact867 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1325 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic75 _ _ _ Shared03.fact892 Shared00.fact1044 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1326 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic73 _ _ _ Shared03.fact870 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1327 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic73 _ _ _ Shared03.fact869 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1328 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic75 _ _ _ Shared03.fact879 Shared00.fact1016 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1329 : ¬(CompactSpace (sp2)) :=
  propLogic74 _ _ _ Shared00.fact1002 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1330 : LocallyCompactSpace (sp2) :=
  propLogic75 _ _ _ Shared03.fact878 Shared00.fact1034 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1331 : PrespectralSpace (sp2) :=
  propLogic75 _ _ _ Shared03.fact877 Shared00.fact1009 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1332 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic74 _ _ _ Shared00.fact997 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1333 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic74 _ _ _ Shared00.fact1037 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1334 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic74 _ _ _ Shared00.fact1064 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1335 : ¬(Finite (sp2)) :=
  propLogic74 _ _ _ Shared00.fact1025 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1336 : Countable (sp2) :=
  propLogic75 _ _ _ fact616 Shared00.fact1021 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1337 : FirstCountableTopology (sp2) :=
  propLogic75 _ _ _ Shared03.fact885 Shared00.fact1030 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1338 : SecondCountableTopology (sp2) :=
  propLogic75 _ _ _ Shared03.fact884 Shared00.fact1049 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1339 : BaireSpace (sp2) :=
  propLogic75 _ _ _ Shared03.fact872 Shared00.fact995 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1340 : T0Space (sp2) :=
  propLogic75 _ _ _ Shared03.fact865 Shared00.fact1056 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1341 : ¬(T1Space (sp13)) :=
  propLogic74 _ _ _ Shared03.fact640 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic74 _ _ _ Shared03.fact632 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1343 : ¬(T2Space (sp13)) :=
  propLogic74 _ _ _ Shared03.fact641 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1344 : TopologyByExample.DSpace (sp13) :=
  propLogic75 _ _ _ Shared00.fact1083 Shared03.fact629 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1345 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic75 _ _ _ Shared02.fact505 Shared03.fact642 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1346 : TopologyByExample.SoberSpace (sp13) :=
  propLogic75 _ _ _ Shared02.fact504 Shared03.fact637 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic74 _ _ _ Shared03.fact643 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1348 : ¬(Finite (sp13)) :=
  propLogic74 _ _ _ Shared03.fact630 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1349 : BaireSpace (sp13) :=
  propLogic75 _ _ _ Shared03.fact872 Shared03.fact622 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1350 : TopologyByExample.TDSpace (sp36) :=
  propLogic12 _ _ fact626 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1351 : ¬(T1Space (sp36)) :=
  have h2958 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2958
  have h2957 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2958
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2957
  have _h2956 : Nonempty (sp61) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1352 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have h2963 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2963
  have h2962 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2963
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2962
  have _h2961 : Nonempty (sp61) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1353 : ¬(T2Space (sp36)) :=
  have h2968 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2968
  have h2967 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2968
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2967
  have _h2966 : Nonempty (sp61) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1354 : TopologyByExample.DSpace (sp36) :=
  propLogic12 _ _ fact630 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1355 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic44 _ _ fact631 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1356 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic44 _ _ fact632 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1357 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic93 _ _ fact633 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1358 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic94 _ _ _ fact634 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1359 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic44 _ _ fact635 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1360 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic44 _ _ fact636 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1361 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic12 _ _ fact637 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1362 : CompactSpace (sp36) :=
  propLogic12 _ _ fact638 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1363 : LocallyCompactSpace (sp36) :=
  propLogic12 _ _ fact639 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1364 : PrespectralSpace (sp36) :=
  propLogic12 _ _ fact640 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1365 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic44 _ _ fact641 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1366 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic44 _ _ fact642 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1367 : ¬(ZeroDimensionalSpace (sp36)) :=
  have h2999 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2999
  have h2998 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2999
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2998
  have _h2997 : Nonempty (sp61) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1368 : ¬(Finite (sp36)) :=
  propLogic44 _ _ fact644 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1369 : Countable (sp36) :=
  propLogic12 _ _ fact645 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1370 : FirstCountableTopology (sp36) :=
  propLogic12 _ _ fact646 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1371 : SecondCountableTopology (sp36) :=
  propLogic12 _ _ fact647 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1372 : BaireSpace (sp36) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1373 : T0Space (sp36) :=
  propLogic12 _ _ fact649 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1374 : TopologyByExample.TDSpace (sp58) :=
  propLogic22 _ _ Shared03.fact1169 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1375 : ¬(T1Space (sp58)) :=
  have _h3016 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1376 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h3019 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1377 : ¬(T2Space (sp58)) :=
  have _h3022 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1378 : TopologyByExample.DSpace (sp58) :=
  propLogic22 _ _ Shared03.fact1181 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1379 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic22 _ _ Shared03.fact1190 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1380 : TopologyByExample.SoberSpace (sp58) :=
  propLogic22 _ _ Shared03.fact1186 («conditional_rule.open-extension-sober» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1381 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic20 _ _ Shared03.fact1168 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1382 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic20 _ _ Shared03.fact1185 («conditional_rule.open-extension-scott» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1383 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic20 _ _ Shared03.fact1171 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1384 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic20 _ _ Shared03.fact1170 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1385 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic22 _ _ Shared03.fact1178 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1386 : CompactSpace (sp58) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1387 : LocallyCompactSpace (sp58) :=
  propLogic22 _ _ Shared03.fact1177 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1388 : PrespectralSpace (sp58) :=
  propLogic22 _ _ Shared03.fact1176 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1389 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic20 _ _ Shared03.fact1174 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1390 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic20 _ _ Shared03.fact1184 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1391 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h3051 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1392 : ¬(Finite TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ Shared03.fact1184 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1393 : ¬(Finite (sp58)) :=
  propLogic20 _ _ fact1392 («conditional_rule.open-extension-finite» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1394 : Countable (sp58) :=
  propLogic22 _ _ Shared03.fact1180 («conditional_rule.open-extension-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1395 : FirstCountableTopology (sp58) :=
  propLogic22 _ _ Shared03.fact1182 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1396 : SecondCountableTopology (sp58) :=
  propLogic22 _ _ Shared03.fact1179 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1397 : BaireSpace (sp58) :=
  propLogic22 _ _ Shared03.fact1173 («conditional_rule.open-extension-baire» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1398 : T0Space (sp58) :=
  propLogic22 _ _ Shared03.fact1187 («conditional_rule.open-extension-t0» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1399 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic46 _ _ _ Shared01.fact1020 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1400 : ¬(T1Space (sp15)) :=
  propLogic43 _ _ _ Shared03.fact696 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic43 _ _ _ Shared03.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1402 : ¬(T2Space (sp15)) :=
  propLogic43 _ _ _ Shared03.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1403 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic46 _ _ _ Shared01.fact1009 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1404 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic46 _ _ _ Shared01.fact1024 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1405 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic46 _ _ _ Shared01.fact1019 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1406 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic46 _ _ _ Shared01.fact992 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1407 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic50 _ _ _ Shared02.fact340 Shared01.fact1017 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1408 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic46 _ _ _ Shared01.fact995 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1409 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic46 _ _ _ Shared01.fact998 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1410 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic50 _ _ _ Shared03.fact677 Shared01.fact1008 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1411 : CompactSpace (sp15) :=
  propLogic50 _ _ _ Shared03.fact1042 Shared01.fact1003 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1412 : LocallyCompactSpace (sp15) :=
  propLogic50 _ _ _ Shared03.fact676 Shared01.fact1015 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1413 : PrespectralSpace (sp15) :=
  propLogic50 _ _ _ Shared03.fact674 Shared01.fact1005 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1414 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic43 _ _ _ Shared03.fact670 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1415 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic43 _ _ _ Shared02.fact337 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1416 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic43 _ _ _ Shared03.fact703 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1417 : ¬(Finite (sp15)) :=
  propLogic43 _ _ _ Shared02.fact332 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1418 : Countable (sp43) :=
  propLogic50 _ _ _ fact616 Shared03.fact653 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1419 : Countable (sp15) :=
  propLogic50 _ _ _ Shared03.fact692 fact1418 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1420 : FirstCountableTopology (sp15) :=
  propLogic50 _ _ _ Shared03.fact1009 Shared01.fact1013 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1421 : SecondCountableTopology (sp15) :=
  propLogic50 _ _ _ Shared03.fact1067 Shared01.fact1018 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1422 : BaireSpace (sp15) :=
  propLogic50 _ _ _ Shared03.fact668 Shared01.fact997 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1423 : T0Space (sp15) :=
  propLogic50 _ _ _ Shared03.fact690 Shared01.fact1021 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1424 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic61 _ _ _ Shared03.fact866 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1425 : ¬(T1Space (sp52)) :=
  propLogic56 _ _ _ Shared03.fact696 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1426 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic56 _ _ _ Shared03.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1427 : ¬(T2Space (sp52)) :=
  propLogic56 _ _ _ Shared03.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1428 : TopologyByExample.DSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact679 Shared00.fact1083 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1429 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic77 _ _ _ Shared02.fact347 Shared02.fact505 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1430 : TopologyByExample.SoberSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact687 Shared02.fact504 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1431 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic61 _ _ _ Shared03.fact867 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1432 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic61 _ _ _ Shared03.fact870 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1433 : CompactSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact1042 Shared02.fact510 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1434 : PrespectralSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact674 Shared03.fact877 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1435 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic56 _ _ _ Shared02.fact337 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1436 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic56 _ _ _ Shared03.fact703 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1437 : ¬(Finite (sp52)) :=
  propLogic56 _ _ _ Shared02.fact332 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1438 : Countable (sp52) :=
  propLogic77 _ _ _ Shared03.fact692 fact616 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1439 : BaireSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact668 Shared03.fact872 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1440 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic46 _ _ _ Shared01.fact1020 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1441 : ¬(T1Space (sp14)) :=
  propLogic43 _ _ _ Shared03.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1442 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic43 _ _ _ Shared03.fact177 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1443 : ¬(T2Space (sp14)) :=
  propLogic43 _ _ _ Shared03.fact190 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1444 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic46 _ _ _ Shared01.fact1009 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1445 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic46 _ _ _ Shared01.fact1024 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1446 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic46 _ _ _ Shared01.fact1019 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1447 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic46 _ _ _ Shared01.fact992 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1448 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic50 _ _ _ Shared03.fact182 Shared01.fact1017 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1449 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic46 _ _ _ Shared01.fact995 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1450 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic46 _ _ _ Shared01.fact998 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1451 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic50 _ _ _ Shared03.fact169 Shared01.fact1008 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1452 : ¬(CompactSpace (sp14)) :=
  propLogic43 _ _ _ Shared03.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1453 : LocallyCompactSpace (sp14) :=
  propLogic50 _ _ _ Shared03.fact168 Shared01.fact1015 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1454 : PrespectralSpace (sp14) :=
  propLogic50 _ _ _ Shared03.fact166 Shared01.fact1005 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1455 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic50 _ _ _ Shared03.fact162 Shared01.fact1001 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1456 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic43 _ _ _ Shared03.fact178 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1457 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic43 _ _ _ Shared03.fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1458 : ¬(Finite (sp14)) :=
  propLogic43 _ _ _ Shared03.fact172 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1459 : Countable (sp14) :=
  propLogic50 _ _ _ Shared03.fact170 fact1418 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1460 : FirstCountableTopology (sp14) :=
  propLogic50 _ _ _ Shared03.fact173 Shared01.fact1013 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1461 : SecondCountableTopology (sp14) :=
  propLogic50 _ _ _ Shared03.fact183 Shared01.fact1018 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1462 : BaireSpace (sp14) :=
  propLogic50 _ _ _ Shared03.fact159 Shared01.fact997 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1463 : T0Space (sp14) :=
  propLogic50 _ _ _ Shared03.fact186 Shared01.fact1021 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1464 : TopologyByExample.DSpace (sp50) :=
  propLogic77 _ _ _ Shared03.fact171 Shared00.fact1083 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1465 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic77 _ _ _ Shared03.fact191 Shared02.fact505 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1466 : TopologyByExample.SoberSpace (sp50) :=
  propLogic77 _ _ _ Shared03.fact184 Shared02.fact504 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1467 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic77 _ _ _ Shared03.fact162 Shared03.fact1120 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1468 : Countable (sp50) :=
  propLogic77 _ _ _ Shared03.fact170 fact616 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1469 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic44 _ _ fact1440 («conditional_rule.open-extension-t-d» (X := (sp14)))
private theorem fact1470 : ¬(T1Space (sp4)) :=
  have h3211 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3211
  have _h3210 : Nonempty (sp14) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp14)))
private theorem fact1471 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have h3215 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3215
  have _h3214 : Nonempty (sp14) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp14)))
private theorem fact1472 : ¬(T2Space (sp4)) :=
  have h3219 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3219
  have _h3218 : Nonempty (sp14) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp14)))
private theorem fact1473 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic44 _ _ fact1444 («conditional_rule.open-extension-d-space» (X := (sp14)))
private theorem fact1474 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic44 _ _ fact1445 («conditional_rule.open-extension-well-filtered» (X := (sp14)))
private theorem fact1475 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic44 _ _ fact1446 («conditional_rule.open-extension-sober» (X := (sp14)))
private theorem fact1476 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic44 _ _ fact1447 («conditional_rule.open-extension-alexandrov» (X := (sp14)))
private theorem fact1477 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic12 _ _ fact1448 («conditional_rule.open-extension-scott» (X := (sp14)))
private theorem fact1478 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic44 _ _ fact1449 («conditional_rule.open-extension-b-space» (X := (sp14)))
private theorem fact1479 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic44 _ _ fact1450 («conditional_rule.open-extension-c-space» (X := (sp14)))
private theorem fact1480 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic12 _ _ fact1451 («conditional_rule.open-extension-core-compact» (X := (sp14)))
private theorem fact1481 : CompactSpace (sp4) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp14)))
private theorem fact1482 : LocallyCompactSpace (sp4) :=
  propLogic12 _ _ fact1453 («conditional_rule.open-extension-locally-compact» (X := (sp14)))
private theorem fact1483 : PrespectralSpace (sp4) :=
  propLogic12 _ _ fact1454 («conditional_rule.open-extension-compact-open-basis» (X := (sp14)))
private theorem fact1484 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic12 _ _ fact1455 («conditional_rule.open-extension-coherent» (X := (sp14)))
private theorem fact1485 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic44 _ _ fact1456 («conditional_rule.open-extension-noetherian» (X := (sp14)))
private theorem fact1486 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h3249 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3249
  have _h3248 : Nonempty (sp14) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1487 : ¬(Finite (sp4)) :=
  propLogic44 _ _ fact1458 («conditional_rule.open-extension-finite» (X := (sp14)))
private theorem fact1488 : Countable (sp4) :=
  propLogic12 _ _ fact1459 («conditional_rule.open-extension-countable» (X := (sp14)))
private theorem fact1489 : FirstCountableTopology (sp4) :=
  propLogic12 _ _ fact1460 («conditional_rule.open-extension-first-countable» (X := (sp14)))
private theorem fact1490 : SecondCountableTopology (sp4) :=
  propLogic12 _ _ fact1461 («conditional_rule.open-extension-second-countable» (X := (sp14)))
private theorem fact1491 : BaireSpace (sp4) :=
  propLogic12 _ _ fact1462 («conditional_rule.open-extension-baire» (X := (sp14)))
private theorem fact1492 : T0Space (sp4) :=
  propLogic12 _ _ fact1463 («conditional_rule.open-extension-t0» (X := (sp14)))
private theorem fact1493 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic44 _ _ Shared02.fact885 («conditional_rule.open-extension-t-d» (X := (sp50)))
private theorem fact1494 : ¬(T1Space (sp28)) :=
  have h3267 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3267
  have _h3266 : Nonempty (sp50) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact1495 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have h3271 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3271
  have _h3270 : Nonempty (sp50) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact1496 : ¬(T2Space (sp28)) :=
  have h3275 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3275
  have _h3274 : Nonempty (sp50) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact1497 : TopologyByExample.DSpace (sp28) :=
  propLogic12 _ _ fact1464 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact1498 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic12 _ _ fact1465 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact1499 : TopologyByExample.SoberSpace (sp28) :=
  propLogic12 _ _ fact1466 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact1500 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic44 _ _ Shared02.fact846 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact1501 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic12 _ _ Shared02.fact881 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact1502 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic44 _ _ Shared02.fact847 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact1503 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic44 _ _ Shared02.fact852 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact1504 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic12 _ _ Shared02.fact863 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact1505 : CompactSpace (sp28) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact1506 : LocallyCompactSpace (sp28) :=
  propLogic12 _ _ Shared02.fact874 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact1507 : PrespectralSpace (sp28) :=
  propLogic12 _ _ Shared02.fact860 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact1508 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic12 _ _ fact1467 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact1509 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic44 _ _ Shared02.fact876 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact1510 : ¬(ZeroDimensionalSpace (sp28)) :=
  have h3305 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3305
  have _h3304 : Nonempty (sp50) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1511 : ¬(Finite (sp28)) :=
  propLogic44 _ _ Shared02.fact865 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact1512 : Countable (sp28) :=
  propLogic12 _ _ fact1468 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact1513 : FirstCountableTopology (sp28) :=
  propLogic12 _ _ Shared02.fact867 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact1514 : SecondCountableTopology (sp28) :=
  propLogic12 _ _ Shared02.fact884 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact1515 : BaireSpace (sp28) :=
  propLogic12 _ _ Shared02.fact851 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact1516 : T0Space (sp28) :=
  propLogic12 _ _ Shared02.fact887 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact1517 : TopologicalSpace.NoetherianSpace (sp43) :=
  propLogic50 _ _ _ Shared03.fact876 Shared03.fact834 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
-- 00000000000111010000000: sum(torus, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact13, fact14, fact16, fact20, fact21, fact25, fact26, fact27, fact28, fact29, fact30, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (47104 : Nat).testBit i.val) :=
  Core.mk_realises 47104 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact13) (dec_true fact14) (dec_true fact16) (dec_false fact20) (dec_true fact21) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47104 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact32, realises98⟩
-- 10000000000111010000000: sum(torus, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (47105 : Nat).testBit i.val) :=
  Core.mk_realises 47105 (dec_true fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_false fact47) (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47105 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact56, realises99⟩
-- 00001000000111010000000: sum(torus, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (47120 : Nat).testBit i.val) :=
  Core.mk_realises 47120 (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47120 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact80, realises100⟩
-- 11001000000111010000000: sum(torus, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (47123 : Nat).testBit i.val) :=
  Core.mk_realises 47123 (dec_true fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact92) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47123 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact104, realises102⟩
-- 00000000000000000001000: sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact128, realises131⟩
-- 00001000000000000001000: product(two-limit-sequence, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (524304 : Nat).testBit i.val) :=
  Core.mk_realises 524304 (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524304 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact152, realises133⟩
-- 11001000000000000001000: sum(rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact170, fact171, fact173, fact174, fact175, fact176, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524307 : Nat).testBit i.val) :=
  Core.mk_realises 524307 (dec_true fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact170) (dec_false fact171) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524307 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact178, realises135⟩
-- 00000000000010000001000: open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact202, realises144⟩
-- 00001000000010000001000: open-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (528400 : Nat).testBit i.val) :=
  Core.mk_realises 528400 (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact226, realises146⟩
-- 11001000000111100001000: product(two-limit-sequence, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared02.fact776, Shared02.fact779, Shared02.fact770, Shared02.fact782, Shared02.fact767, Shared02.fact783, Shared02.fact774, Shared02.fact746, Shared02.fact772, Shared02.fact747, Shared02.fact749, Shared02.fact759, Shared02.fact754, Shared02.fact771, Shared02.fact756, Shared02.fact751, fact169, Shared02.fact786, fact172, Shared02.fact764, Shared02.fact768, Shared02.fact773, Shared02.fact748⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555027 : Nat).testBit i.val) :=
  Core.mk_realises 555027 (dec_true Shared02.fact776) (dec_true Shared02.fact779) (dec_false Shared02.fact770) (dec_false Shared02.fact782) (dec_true Shared02.fact767) (dec_false Shared02.fact783) (dec_false Shared02.fact774) (dec_false Shared02.fact746) (dec_false Shared02.fact772) (dec_false Shared02.fact747) (dec_false Shared02.fact749) (dec_true Shared02.fact759) (dec_true Shared02.fact754) (dec_true Shared02.fact771) (dec_true Shared02.fact756) (dec_false Shared02.fact751) (dec_false fact169) (dec_false Shared02.fact786) (dec_false fact172) (dec_true Shared02.fact764) (dec_false Shared02.fact768) (dec_false Shared02.fact773) (dec_false Shared02.fact748)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555027 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared02.fact778, realises165⟩
-- 00000000100101000000100: sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact236, fact237, fact239, fact241, fact242, fact244, fact245, fact247, fact248, fact249, fact250, fact251, fact253, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  Core.mk_realises 1059072 (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact236) (dec_false fact237) (dec_false fact239) (dec_true fact241) (dec_false fact242) (dec_true fact244) (dec_false fact245) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact253) (dec_false fact255) (dec_false fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact258, realises232⟩
-- 00000000100111000000100: open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness240 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) := ⟨fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises240 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  Core.mk_realises 1063168 (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact282, realises240⟩
-- 00000000100101100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness248 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact292, fact293, fact295, fact296, fact297, fact299, fact300, fact302, fact303, fact305, fact306, fact307, fact309, fact310, fact311, fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises248 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  Core.mk_realises 1075456 (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact292) (dec_true fact293) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact299) (dec_true fact300) (dec_true fact302) (dec_false fact303) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact313, realises248⟩
-- 10000000000111010000100: sum(torus, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness288 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact323, fact324, fact327, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact341, fact342, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises288 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1095681 : Nat).testBit i.val) :=
  Core.mk_realises 1095681 (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact323) (dec_false fact324) (dec_false fact327) (dec_false fact330) (dec_true fact331) (dec_true fact332) (dec_true fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact341) (dec_false fact342) (dec_false fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow288 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095681 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact344, realises288⟩
-- 00000000100101110000100: sum(discrete-reals, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness300 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact345, fact347, fact349, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact366, fact367, fact368, fact369, fact370, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises300 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  Core.mk_realises 1108224 (dec_false fact345) (dec_false fact347) (dec_false fact349) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_true fact361) (dec_true fact362) (dec_true fact363) (dec_false fact364) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact372, realises300⟩
-- 00000000100101000000110: sum(real-scott, sum(poset-two-zeros, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness344 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact382, fact383, fact385, fact387, fact388, fact390, fact391, fact393, fact394, fact395, fact396, fact397, fact399, fact401, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises344 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3156224 : Nat).testBit i.val) :=
  Core.mk_realises 3156224 (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact382) (dec_false fact383) (dec_false fact385) (dec_true fact387) (dec_false fact388) (dec_true fact390) (dec_false fact391) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact399) (dec_true fact401) (dec_false fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow344 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact404, realises344⟩
-- 10001000000111000000110: sum(torus, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness350 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact429, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises350 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3160081 : Nat).testBit i.val) :=
  Core.mk_realises 3160081 (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_true fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_true fact429) (dec_false fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow350 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160081 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact431, realises350⟩
-- 11001000000111000000110: sum(torus, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness351 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises351 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160083 : Nat).testBit i.val) :=
  Core.mk_realises 3160083 (dec_true fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_true fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452) (dec_true fact453) (dec_false fact454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow351 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160083 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact455, realises351⟩
-- 00000000100111000000110: open-extension(sum(real-scott, sum(poset-two-zeros, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness352 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises352 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (3160320 : Nat).testBit i.val) :=
  Core.mk_realises 3160320 (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_true fact467) (dec_true fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact476) (dec_true fact477) (dec_false fact478)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow352 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact479, realises352⟩
-- 00000000100101010000110: sum(real-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness392 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨Shared03.fact1131, fact480, fact481, fact482, Shared03.fact1125, Shared03.fact1133, Shared03.fact1130, Shared03.fact1114, Shared03.fact1129, Shared03.fact1116, Shared03.fact1118, Shared03.fact1124, Shared03.fact1122, Shared03.fact1127, Shared03.fact1123, Shared03.fact1121, fact483, fact484, fact485, fact486, Shared03.fact1126, fact487, Shared03.fact1117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises392 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (3188992 : Nat).testBit i.val) :=
  Core.mk_realises 3188992 (dec_false Shared03.fact1131) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false Shared03.fact1125) (dec_false Shared03.fact1133) (dec_false Shared03.fact1130) (dec_false Shared03.fact1114) (dec_true Shared03.fact1129) (dec_false Shared03.fact1116) (dec_false Shared03.fact1118) (dec_true Shared03.fact1124) (dec_false Shared03.fact1122) (dec_true Shared03.fact1127) (dec_false Shared03.fact1123) (dec_true Shared03.fact1121) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_true Shared03.fact1126) (dec_true fact487) (dec_false Shared03.fact1117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow392 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared03.fact1132, realises392⟩
-- 10000000000111010000110: sum(torus, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness396 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises396 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3192833 : Nat).testBit i.val) :=
  Core.mk_realises 3192833 (dec_true fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_true fact501) (dec_true fact502) (dec_true fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_true fact510) (dec_true fact511) (dec_false fact512)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow396 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192833 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact513, realises396⟩
-- 00001000000111010000110: sum(torus, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness397 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises397 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3192848 : Nat).testBit i.val) :=
  Core.mk_realises 3192848 (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_true fact525) (dec_true fact526) (dec_true fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_true fact534) (dec_true fact535) (dec_false fact536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow397 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192848 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact537, realises397⟩
-- 11001000000111010000110: sum(torus, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness399 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) := ⟨fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises399 : Core.studyRow ((Circle × Circle) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3192851 : Nat).testBit i.val) :=
  Core.mk_realises 3192851 (dec_true fact538) (dec_true fact539) (dec_false fact540) (dec_false fact541) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_true fact550) (dec_true fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_true fact558) (dec_true fact559) (dec_false fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow399 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192851 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (CofiniteTopology ℕ)), inferInstance, fact561, realises399⟩
-- 00000000100111010000110: open-extension(sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness400 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises400 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3193088 : Nat).testBit i.val) :=
  Core.mk_realises 3193088 (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_false fact571) (dec_false fact572) (dec_true fact573) (dec_true fact574) (dec_true fact575) (dec_false fact576) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_true fact582) (dec_true fact583) (dec_false fact584)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow400 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact585, realises400⟩
-- 00000000100101100001110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness439 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact595, fact597, fact599, fact601, fact603, fact605, fact607, fact609, fact611, fact613, fact614, fact615, fact618, fact620, fact622, fact623⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises439 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3696896 : Nat).testBit i.val) :=
  Core.mk_realises 3696896 (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact595) (dec_true fact597) (dec_false fact599) (dec_false fact601) (dec_true fact603) (dec_false fact605) (dec_true fact607) (dec_true fact609) (dec_false fact611) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_true fact618) (dec_true fact620) (dec_true fact622) (dec_false fact623)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow439 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact625, realises439⟩
-- 11001000000111100001110: sum(cofinite-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness448 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises448 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (3700755 : Nat).testBit i.val) :=
  Core.mk_realises 3700755 (dec_true fact626) (dec_true fact627) (dec_false fact628) (dec_false fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_true fact637) (dec_true fact638) (dec_true fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact645) (dec_true fact646) (dec_true fact647) (dec_false fact648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow448 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700755 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact649, realises448⟩
-- 00000000100111100001110: sum(poset-two-zeros, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness449 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact670, fact671, fact672, fact673⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises449 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3700992 : Nat).testBit i.val) :=
  Core.mk_realises 3700992 (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_true fact662) (dec_true fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_true fact670) (dec_true fact671) (dec_true fact672) (dec_false fact673)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow449 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact674, realises449⟩
-- 00000000100101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness473 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises473 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3729664 : Nat).testBit i.val) :=
  Core.mk_realises 3729664 (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_true fact688) (dec_true fact689) (dec_true fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_true fact695) (dec_true fact696) (dec_false fact697)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow473 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact698, realises473⟩
-- 00000000100111110001110: open-extension(sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness483 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises483 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (3733760 : Nat).testBit i.val) :=
  Core.mk_realises 3733760 (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_true fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_true fact719) (dec_true fact720) (dec_false fact721)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow483 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact722, realises483⟩
-- 00000000100111111001110: sum(nat-upper-alexandrov, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness493 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨Shared02.fact952, fact346, fact348, fact350, Shared02.fact946, Shared02.fact954, Shared02.fact951, Shared02.fact937, Shared02.fact949, Shared02.fact938, Shared02.fact940, Shared02.fact945, Shared02.fact943, Shared02.fact948, Shared02.fact944, Shared02.fact942, fact723, fact365, fact724, fact669, Shared02.fact947, Shared02.fact950, Shared02.fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises493 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (3799296 : Nat).testBit i.val) :=
  Core.mk_realises 3799296 (dec_false Shared02.fact952) (dec_false fact346) (dec_false fact348) (dec_false fact350) (dec_false Shared02.fact946) (dec_false Shared02.fact954) (dec_false Shared02.fact951) (dec_false Shared02.fact937) (dec_true Shared02.fact949) (dec_false Shared02.fact938) (dec_false Shared02.fact940) (dec_true Shared02.fact945) (dec_true Shared02.fact943) (dec_true Shared02.fact948) (dec_true Shared02.fact944) (dec_true Shared02.fact942) (dec_true fact723) (dec_false fact365) (dec_false fact724) (dec_true fact669) (dec_true Shared02.fact947) (dec_true Shared02.fact950) (dec_false Shared02.fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow493 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact953, realises493⟩
-- 11001000000111000000001: sum(torus, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness543 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises543 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208659 : Nat).testBit i.val) :=
  Core.mk_realises 4208659 (dec_true fact725) (dec_true fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow543 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208659 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact748, realises543⟩
-- 10001110000101100000001: product(thomas-plank, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness558 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact749, fact750, fact751, fact752, fact753, fact755, fact754, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises558 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4221041 : Nat).testBit i.val) :=
  Core.mk_realises 4221041 (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_true fact755) (dec_true fact754) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_true fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow558 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221041 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact772, realises558⟩
-- 00000000000111010000001: sum(torus, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness622 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises622 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4241408 : Nat).testBit i.val) :=
  Core.mk_realises 4241408 (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_true fact785) (dec_true fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow622 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241408 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact796, realises622⟩
-- 10000000000111010000001: closed-extension(sum(torus, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness623 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises623 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4241409 : Nat).testBit i.val) :=
  Core.mk_realises 4241409 (dec_true fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_true fact809) (dec_true fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow623 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact820, realises623⟩
-- 00001000000111010000001: sum(torus, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness624 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises624 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4241424 : Nat).testBit i.val) :=
  Core.mk_realises 4241424 (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_true fact833) (dec_true fact834) (dec_false fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow624 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241424 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact844, realises624⟩
-- 11001000000111010000001: sum(torus, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness626 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) := ⟨fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises626 : Core.studyRow ((Circle × Circle) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4241427 : Nat).testBit i.val) :=
  Core.mk_realises 4241427 (dec_true fact845) (dec_true fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_true fact857) (dec_true fact858) (dec_false fact859) (dec_true fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_true fact867)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow626 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241427 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (CofiniteTopology ℝ)), inferInstance, fact868, realises626⟩
-- 00001110000111010000001: sum(torus, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness627 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises627 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4241520 : Nat).testBit i.val) :=
  Core.mk_realises 4241520 (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_true fact881) (dec_true fact882) (dec_false fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow627 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241520 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact892, realises627⟩
-- 00000000000000000001001: closed-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness673 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises673 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow673 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact916, realises673⟩
-- 00001000000000000001001: closed-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness675 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises675 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  Core.mk_realises 4718608 (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow675 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact940, realises675⟩
-- 00000000000010000001001: closed-extension(open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness684 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact941, fact943, fact945, fact949, fact942, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact944, fact960, fact967, fact968, fact969, fact965, fact970, fact971⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises684 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  Core.mk_realises 4722688 (dec_false fact941) (dec_false fact943) (dec_false fact945) (dec_false fact949) (dec_false fact942) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_false fact944) (dec_false fact960) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_false fact965) (dec_false fact970) (dec_true fact971)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow684 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact972, realises684⟩
-- 00001000000010000001001: closed-extension(open-extension(product(two-limit-sequence, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness686 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact973, fact974, fact976, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact975, fact992, fact999, fact1000, fact1001, fact997, fact1002, fact1003⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises686 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  Core.mk_realises 4722704 (dec_false fact973) (dec_false fact974) (dec_false fact976) (dec_false fact980) (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_false fact975) (dec_false fact992) (dec_false fact999) (dec_false fact1000) (dec_true fact1001) (dec_false fact997) (dec_false fact1002) (dec_true fact1003)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow686 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1004, realises686⟩
-- 10000000000111000000101: sum(torus, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness769 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises769 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5257217 : Nat).testBit i.val) :=
  Core.mk_realises 5257217 (dec_true fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_true fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_true fact1025) (dec_false fact1026) (dec_true fact1027)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow769 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257217 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1028, realises769⟩
-- 00000000100101100000101: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness787 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises787 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  Core.mk_realises 5269760 (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_false fact1041) (dec_true fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049) (dec_false fact1050) (dec_true fact1051)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow787 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1052, realises787⟩
-- 00001110100101100000101: sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness788 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact283, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact291, fact235, fact294, fact238, fact240, fact298, fact243, fact301, fact246, fact304, fact1059, fact1060, fact308, fact252, fact254, fact1061⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises788 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  Core.mk_realises 5269872 (dec_false fact283) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_true fact1057) (dec_true fact1058) (dec_false fact291) (dec_true fact235) (dec_false fact294) (dec_false fact238) (dec_true fact240) (dec_false fact298) (dec_true fact243) (dec_true fact301) (dec_false fact246) (dec_false fact304) (dec_false fact1059) (dec_false fact1060) (dec_false fact308) (dec_true fact252) (dec_false fact254) (dec_true fact1061)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow788 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact257, realises788⟩
-- 00000000000111010000101: sum(torus, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness837 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises837 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  Core.mk_realises 5289984 (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_true fact1074) (dec_true fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_true fact1084)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow837 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1085, realises837⟩
-- 10000000000111010000101: sum(torus, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness838 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises838 : Core.studyRow ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  Core.mk_realises 5289985 (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_true fact1098) (dec_true fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_true fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow838 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1109, realises838⟩
-- 00000000100101110000101: sum(discrete-reals, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness855 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises855 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  Core.mk_realises 5302528 (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121) (dec_false fact1122) (dec_true fact1123) (dec_true fact1124) (dec_true fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_true fact1132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow855 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1133, realises855⟩
-- 00001110100101110000101: sum(discrete-reals, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness856 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared03.fact895, Shared03.fact898, Shared03.fact889, Shared03.fact900, fact1134, fact1135, fact1136, Shared03.fact868, Shared03.fact893, Shared03.fact871, Shared03.fact874, Shared03.fact880, Shared03.fact875, Shared03.fact890, fact1137, fact1138, Shared03.fact891, Shared03.fact903, Shared03.fact882, Shared03.fact881, Shared03.fact886, Shared03.fact894, Shared03.fact873⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises856 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  Core.mk_realises 5302640 (dec_false Shared03.fact895) (dec_false Shared03.fact898) (dec_false Shared03.fact889) (dec_false Shared03.fact900) (dec_true fact1134) (dec_true fact1135) (dec_true fact1136) (dec_false Shared03.fact868) (dec_true Shared03.fact893) (dec_false Shared03.fact871) (dec_false Shared03.fact874) (dec_true Shared03.fact880) (dec_false Shared03.fact875) (dec_true Shared03.fact890) (dec_true fact1137) (dec_true fact1138) (dec_false Shared03.fact891) (dec_false Shared03.fact903) (dec_false Shared03.fact882) (dec_false Shared03.fact881) (dec_true Shared03.fact886) (dec_false Shared03.fact894) (dec_true Shared03.fact873)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow856 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared03.fact896, realises856⟩
-- 00000000000111111000101: product(closed-ray-omega-one, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness877 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared02.fact522, fact1139, fact1140, fact1141, Shared02.fact515, Shared02.fact524, Shared02.fact521, Shared02.fact497, Shared02.fact520, Shared02.fact500, Shared02.fact507, Shared02.fact514, Shared02.fact511, Shared02.fact519, Shared02.fact512, Shared02.fact509, Shared02.fact508, fact1142, fact1143, fact1144, Shared02.fact518, fact1145, Shared02.fact506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises877 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5371904 : Nat).testBit i.val) :=
  Core.mk_realises 5371904 (dec_false Shared02.fact522) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false Shared02.fact515) (dec_false Shared02.fact524) (dec_false Shared02.fact521) (dec_false Shared02.fact497) (dec_false Shared02.fact520) (dec_false Shared02.fact500) (dec_false Shared02.fact507) (dec_true Shared02.fact514) (dec_true Shared02.fact511) (dec_true Shared02.fact519) (dec_true Shared02.fact512) (dec_true Shared02.fact509) (dec_true Shared02.fact508) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true Shared02.fact518) (dec_false fact1145) (dec_true Shared02.fact506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow877 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371904 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact523, realises877⟩
-- 10001000000111000000111: closed-extension(sum(torus, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness918 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises918 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354385 : Nat).testBit i.val) :=
  Core.mk_realises 7354385 (dec_true fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_true fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1167) (dec_true fact1168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow918 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1169, realises918⟩
-- 10000000000111010000111: sum(torus, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness979 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises979 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7387137 : Nat).testBit i.val) :=
  Core.mk_realises 7387137 (dec_true fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_true fact1182) (dec_true fact1183) (dec_false fact1184) (dec_true fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_true fact1191) (dec_true fact1192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow979 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387137 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1193, realises979⟩
-- 00001000000111010000111: closed-extension(sum(torus, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness980 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises980 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7387152 : Nat).testBit i.val) :=
  Core.mk_realises 7387152 (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_true fact1206) (dec_true fact1207) (dec_false fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_true fact1215) (dec_true fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow980 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1217, realises980⟩
-- 10001000000111010000111: closed-extension(sum(torus, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness981 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises981 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7387153 : Nat).testBit i.val) :=
  Core.mk_realises 7387153 (dec_true fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_true fact1230) (dec_true fact1231) (dec_false fact1232) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_true fact1239) (dec_true fact1240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow981 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1241, realises981⟩
-- 00001110000111010000111: sum(torus, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness982 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises982 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7387248 : Nat).testBit i.val) :=
  Core.mk_realises 7387248 (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_true fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_true fact1254) (dec_true fact1255) (dec_false fact1256) (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_true fact1263) (dec_true fact1264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow982 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387248 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1265, realises982⟩
-- 11111110000111010000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness984 : (TopologyByExample.TDSpace (Circle × Circle)) ∧ (T1Space (Circle × Circle)) ∧ (TopologyByExample.KCSpace (Circle × Circle)) ∧ (T2Space (Circle × Circle)) ∧ (TopologyByExample.DSpace (Circle × Circle)) ∧ (TopologyByExample.WellFilteredSpace (Circle × Circle)) ∧ (TopologyByExample.SoberSpace (Circle × Circle)) ∧ (¬(AlexandrovDiscrete (Circle × Circle))) ∧ (¬(TopologyByExample.ScottTopologySpace (Circle × Circle))) ∧ (¬(TopologyByExample.BSpace (Circle × Circle))) ∧ (¬(TopologyByExample.CSpace (Circle × Circle))) ∧ (TopologyByExample.CoreCompactSpace (Circle × Circle)) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (¬(PrespectralSpace (Circle × Circle))) ∧ (TopologyByExample.CoherentSpace (Circle × Circle)) ∧ (¬(TopologicalSpace.NoetherianSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(Finite (Circle × Circle))) ∧ (¬(Countable (Circle × Circle))) ∧ (FirstCountableTopology (Circle × Circle)) ∧ (SecondCountableTopology (Circle × Circle)) ∧ (BaireSpace (Circle × Circle)) := ⟨Shared03.fact1160, Shared03.fact1163, Shared03.fact1146, Shared03.fact1145, Shared03.fact1156, Shared03.fact1164, Shared03.fact1158, fact322, fact497, fact326, fact329, fact12, Shared03.fact1148, fact15, fact19, Shared03.fact1147, fact24, fact1266, fact1268, Shared03.fact1153, fact340, fact428, Shared03.fact1144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises984 : Core.studyRow (Circle × Circle) = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  Core.mk_realises 7387263 (dec_true Shared03.fact1160) (dec_true Shared03.fact1163) (dec_true Shared03.fact1146) (dec_true Shared03.fact1145) (dec_true Shared03.fact1156) (dec_true Shared03.fact1164) (dec_true Shared03.fact1158) (dec_false fact322) (dec_false fact497) (dec_false fact326) (dec_false fact329) (dec_true fact12) (dec_true Shared03.fact1148) (dec_true fact15) (dec_false fact19) (dec_true Shared03.fact1147) (dec_false fact24) (dec_false fact1266) (dec_false fact1268) (dec_false Shared03.fact1153) (dec_true fact340) (dec_true fact428) (dec_true Shared03.fact1144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow984 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, Shared03.fact1162, realises984⟩
-- 00001110000101100001111: sum(khalimsky-line, product(two-limit-sequence, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1032 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1032 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  Core.mk_realises 7891056 (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_true fact1274) (dec_true fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_true fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290) (dec_true fact1291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1032 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1292, realises1032⟩
-- 10001110000101100001111: sum(khalimsky-line, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1033 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1033 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  Core.mk_realises 7891057 (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_true fact1298) (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_true fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1033 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1316, realises1033⟩
-- 00000000100101100001111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1035 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1035 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7891200 : Nat).testBit i.val) :=
  Core.mk_realises 7891200 (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_false fact1329) (dec_true fact1330) (dec_true fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_true fact1337) (dec_true fact1338) (dec_true fact1339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1035 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1340, realises1035⟩
-- 00001110100101100001111: sum(two-chains-top-scott, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1036 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact586, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact594, fact596, fact598, fact600, fact602, fact604, fact606, fact608, fact610, fact612, fact1347, fact1348, fact617, fact619, fact621, fact1349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1036 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7891312 : Nat).testBit i.val) :=
  Core.mk_realises 7891312 (dec_false fact586) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_true fact1345) (dec_true fact1346) (dec_false fact594) (dec_true fact596) (dec_false fact598) (dec_false fact600) (dec_true fact602) (dec_false fact604) (dec_true fact606) (dec_true fact608) (dec_false fact610) (dec_false fact612) (dec_false fact1347) (dec_false fact1348) (dec_true fact617) (dec_true fact619) (dec_true fact621) (dec_true fact1349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1036 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact624, realises1036⟩
-- 10001000000111100001111: closed-extension(sum(cofinite-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1046 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1046 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7895057 : Nat).testBit i.val) :=
  Core.mk_realises 7895057 (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1046 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1373, realises1046⟩
-- 10001110000111100001111: open-extension(two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1048 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) := ⟨fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1393, fact1394, fact1395, fact1396, fact1397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1048 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7895153 : Nat).testBit i.val) :=
  Core.mk_realises 7895153 (dec_true fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_true fact1379) (dec_true fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1393) (dec_true fact1394) (dec_true fact1395) (dec_true fact1396) (dec_true fact1397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1048 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)), inferInstance, fact1398, realises1048⟩
-- 11001110000111100001111: two-limit-sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1049 : (TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence) ∧ (T1Space TopologyByExample.TwoLimitSequence) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(T2Space TopologyByExample.TwoLimitSequence)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoLimitSequence) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence) ∧ (CompactSpace TopologyByExample.TwoLimitSequence) ∧ (LocallyCompactSpace TopologyByExample.TwoLimitSequence) ∧ (PrespectralSpace TopologyByExample.TwoLimitSequence) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(Finite TopologyByExample.TwoLimitSequence)) ∧ (Countable TopologyByExample.TwoLimitSequence) ∧ (FirstCountableTopology TopologyByExample.TwoLimitSequence) ∧ (SecondCountableTopology TopologyByExample.TwoLimitSequence) ∧ (BaireSpace TopologyByExample.TwoLimitSequence) := ⟨Shared03.fact1169, Shared03.fact1165, Shared03.fact1183, Shared03.fact1188, Shared03.fact1181, Shared03.fact1190, Shared03.fact1186, Shared03.fact1168, Shared03.fact1185, Shared03.fact1171, Shared03.fact1170, Shared03.fact1178, Shared03.fact1175, Shared03.fact1177, Shared03.fact1176, Shared03.fact1174, Shared03.fact1184, Shared03.fact1191, fact1392, Shared03.fact1180, Shared03.fact1182, Shared03.fact1179, Shared03.fact1173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1049 : Core.studyRow (TopologyByExample.TwoLimitSequence) = (fun i ↦ (7895155 : Nat).testBit i.val) :=
  Core.mk_realises 7895155 (dec_true Shared03.fact1169) (dec_true Shared03.fact1165) (dec_false Shared03.fact1183) (dec_false Shared03.fact1188) (dec_true Shared03.fact1181) (dec_true Shared03.fact1190) (dec_true Shared03.fact1186) (dec_false Shared03.fact1168) (dec_false Shared03.fact1185) (dec_false Shared03.fact1171) (dec_false Shared03.fact1170) (dec_true Shared03.fact1178) (dec_true Shared03.fact1175) (dec_true Shared03.fact1177) (dec_true Shared03.fact1176) (dec_false Shared03.fact1174) (dec_false Shared03.fact1184) (dec_false Shared03.fact1191) (dec_false fact1392) (dec_true Shared03.fact1180) (dec_true Shared03.fact1182) (dec_true Shared03.fact1179) (dec_true Shared03.fact1173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1049 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895155 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoLimitSequence), inferInstance, Shared03.fact1187, realises1049⟩
-- 00000000100111100001111: sum(poset-two-zeros, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1050 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1419, fact1420, fact1421, fact1422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1050 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7895296 : Nat).testBit i.val) :=
  Core.mk_realises 7895296 (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_true fact1422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1050 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1423, realises1050⟩
-- 00001110100111100001111: sum(poset-two-zeros, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1051 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact381, fact1432, fact384, fact386, fact1433, fact389, fact1434, fact392, fact1435, fact1436, fact1437, fact1438, fact398, fact400, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1051 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7895408 : Nat).testBit i.val) :=
  Core.mk_realises 7895408 (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_true fact1429) (dec_true fact1430) (dec_false fact1431) (dec_true fact381) (dec_false fact1432) (dec_false fact384) (dec_true fact386) (dec_true fact1433) (dec_true fact389) (dec_true fact1434) (dec_false fact392) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_true fact398) (dec_true fact400) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1051 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact403, realises1051⟩
-- 00000000100101110001111: sum(khalimsky-line, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1077 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1077 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7923968 : Nat).testBit i.val) :=
  Core.mk_realises 7923968 (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451) (dec_false fact1452) (dec_true fact1453) (dec_true fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1077 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1463, realises1077⟩
-- 00001110100101110001111: sum(khalimsky-line, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1078 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared02.fact885, Shared02.fact892, Shared02.fact873, Shared02.fact897, fact1464, fact1465, fact1466, Shared02.fact846, Shared02.fact881, Shared02.fact847, Shared02.fact852, Shared02.fact863, Shared02.fact856, Shared02.fact874, Shared02.fact860, fact1467, Shared02.fact876, Shared02.fact898, Shared02.fact865, fact1468, Shared02.fact867, Shared02.fact884, Shared02.fact851⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1078 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7924080 : Nat).testBit i.val) :=
  Core.mk_realises 7924080 (dec_false Shared02.fact885) (dec_false Shared02.fact892) (dec_false Shared02.fact873) (dec_false Shared02.fact897) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466) (dec_false Shared02.fact846) (dec_true Shared02.fact881) (dec_false Shared02.fact847) (dec_false Shared02.fact852) (dec_true Shared02.fact863) (dec_false Shared02.fact856) (dec_true Shared02.fact874) (dec_true Shared02.fact860) (dec_true fact1467) (dec_false Shared02.fact876) (dec_false Shared02.fact898) (dec_false Shared02.fact865) (dec_true fact1468) (dec_true Shared02.fact867) (dec_true Shared02.fact884) (dec_true Shared02.fact851)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1078 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7924080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact887, realises1078⟩
-- 00000000100111110001111: open-extension(sum(khalimsky-line, sum(two-chains-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1091 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1091 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7928064 : Nat).testBit i.val) :=
  Core.mk_realises 7928064 (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480) (dec_true fact1481) (dec_true fact1482) (dec_true fact1483) (dec_true fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1091 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7928064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1492, realises1091⟩
-- 00001110100111110001111: open-extension(sum(khalimsky-line, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1092 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1092 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7928176 : Nat).testBit i.val) :=
  Core.mk_realises 7928176 (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499) (dec_false fact1500) (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_true fact1504) (dec_true fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1092 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7928176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1516, realises1092⟩
-- 00000000100111111001111: sum(two-chains-top-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1104 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨Shared01.fact1020, Shared01.fact1022, Shared01.fact1014, Shared01.fact1023, Shared01.fact1009, Shared01.fact1024, Shared01.fact1019, Shared01.fact992, Shared01.fact1017, Shared01.fact995, Shared01.fact998, Shared01.fact1008, Shared01.fact1003, Shared01.fact1015, Shared01.fact1005, Shared01.fact1001, fact1517, Shared01.fact1025, Shared01.fact1010, fact1418, Shared01.fact1013, Shared01.fact1018, Shared01.fact997⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1104 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7993600 : Nat).testBit i.val) :=
  Core.mk_realises 7993600 (dec_false Shared01.fact1020) (dec_false Shared01.fact1022) (dec_false Shared01.fact1014) (dec_false Shared01.fact1023) (dec_false Shared01.fact1009) (dec_false Shared01.fact1024) (dec_false Shared01.fact1019) (dec_false Shared01.fact992) (dec_true Shared01.fact1017) (dec_false Shared01.fact995) (dec_false Shared01.fact998) (dec_true Shared01.fact1008) (dec_true Shared01.fact1003) (dec_true Shared01.fact1015) (dec_true Shared01.fact1005) (dec_true Shared01.fact1001) (dec_true fact1517) (dec_false Shared01.fact1025) (dec_false Shared01.fact1010) (dec_true fact1418) (dec_true Shared01.fact1013) (dec_true Shared01.fact1018) (dec_true Shared01.fact997)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared01.fact1021, realises1104⟩
-- 00001110100111111001111: two-chains-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1105 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoChainsTopScottSpace)) ∧ (Countable TopologyByExample.TwoChainsTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace) ∧ (BaireSpace TopologyByExample.TwoChainsTopScottSpace) := ⟨Shared03.fact866, Shared03.fact897, Shared03.fact888, Shared03.fact899, Shared00.fact1083, Shared02.fact505, Shared02.fact504, Shared03.fact867, Shared03.fact892, Shared03.fact870, Shared03.fact869, Shared03.fact879, Shared02.fact510, Shared03.fact878, Shared03.fact877, Shared03.fact1120, Shared03.fact876, Shared03.fact902, Shared03.fact887, fact616, Shared03.fact885, Shared03.fact884, Shared03.fact872⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1105 : Core.studyRow (TopologyByExample.TwoChainsTopScottSpace) = (fun i ↦ (7993712 : Nat).testBit i.val) :=
  Core.mk_realises 7993712 (dec_false Shared03.fact866) (dec_false Shared03.fact897) (dec_false Shared03.fact888) (dec_false Shared03.fact899) (dec_true Shared00.fact1083) (dec_true Shared02.fact505) (dec_true Shared02.fact504) (dec_false Shared03.fact867) (dec_true Shared03.fact892) (dec_false Shared03.fact870) (dec_false Shared03.fact869) (dec_true Shared03.fact879) (dec_true Shared02.fact510) (dec_true Shared03.fact878) (dec_true Shared03.fact877) (dec_true Shared03.fact1120) (dec_true Shared03.fact876) (dec_false Shared03.fact902) (dec_false Shared03.fact887) (dec_true fact616) (dec_true Shared03.fact885) (dec_true Shared03.fact884) (dec_true Shared03.fact872)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoChainsTopScottSpace), inferInstance, Shared03.fact865, realises1105⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
