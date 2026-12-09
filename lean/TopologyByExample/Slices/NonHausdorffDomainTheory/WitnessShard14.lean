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
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffExamples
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
  propLogic55 _ _ _ Shared00.fact619 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp39)) :=
  propLogic55 _ _ _ Shared00.fact622 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic55 _ _ _ Shared00.fact611 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp39)) :=
  propLogic55 _ _ _ Shared00.fact624 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic55 _ _ _ Shared00.fact606 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic55 _ _ _ Shared00.fact625 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic55 _ _ _ Shared00.fact618 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic55 _ _ _ Shared00.fact595 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic55 _ _ _ Shared00.fact614 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic55 _ _ _ Shared00.fact596 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic55 _ _ _ Shared00.fact599 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic3 _ _ Shared03.fact1008 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
private theorem fact12 : TopologyByExample.CoreCompactSpace (Circle × Circle) :=
  propLogic90 _ _ fact11 fact11 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact13 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic63 _ _ _ fact12 Shared00.fact604 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : CompactSpace (sp39) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared00.fact602 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : LocallyCompactSpace (Circle × Circle) :=
  propLogic90 _ _ Shared03.fact1008 Shared03.fact1008 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact16 : LocallyCompactSpace (sp39) :=
  propLogic63 _ _ _ fact15 Shared00.fact612 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
private theorem fact18 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic120 _ _ _ _ _ Shared03.fact1002 Shared03.fact1009 Shared03.fact1004 fact17 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
private theorem fact19 : ¬(PrespectralSpace Circle) :=
  propLogic2 _ _ _ Shared03.fact1010 fact18 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (Circle)))
private theorem fact20 : ¬(PrespectralSpace (Circle × Circle)) :=
  have _h41 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h42 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic88 _ _ fact19 («conditional_rule.product-compact-open-basis» (X := (Circle)) (Y := (Circle)))
private theorem fact21 : ¬(PrespectralSpace (sp39)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic63 _ _ _ Shared03.fact1015 Shared00.fact601 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : FirstCountableTopology Circle :=
  propLogic3 _ _ Shared03.fact1004 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace Circle) :=
  propLogic85 _ _ _ _ Shared03.fact1025 fact23 Shared03.fact1020 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (Circle)))
private theorem fact25 : ¬(TopologicalSpace.NoetherianSpace (Circle × Circle)) :=
  have _h53 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h54 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic88 _ _ fact24 («conditional_rule.product-noetherian» (X := (Circle)) (Y := (Circle)))
private theorem fact26 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic54 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact27 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic55 _ _ _ Shared00.fact628 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact28 : ¬(Finite (sp39)) :=
  propLogic55 _ _ _ Shared00.fact608 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact29 : ¬(Countable (sp39)) :=
  propLogic55 _ _ _ Shared00.fact605 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact30 : ¬(FirstCountableTopology (sp39)) :=
  propLogic55 _ _ _ Shared00.fact609 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact31 : ¬(SecondCountableTopology (sp39)) :=
  propLogic55 _ _ _ Shared00.fact615 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact32 : ¬(BaireSpace (sp39)) :=
  propLogic55 _ _ _ Shared00.fact598 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact33 : T0Space (sp39) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared00.fact620 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact34 : TopologyByExample.TDSpace (sp48) :=
  propLogic63 _ _ _ Shared03.fact1028 Shared03.fact662 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(T1Space (sp48)) :=
  propLogic55 _ _ _ Shared03.fact664 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact657 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(T2Space (sp48)) :=
  propLogic55 _ _ _ Shared03.fact666 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact653 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact667 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact661 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic55 _ _ _ Shared03.fact642 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact659 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact643 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact645 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic63 _ _ _ fact12 Shared03.fact651 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : CompactSpace (sp48) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared03.fact649 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact47 : LocallyCompactSpace (sp48) :=
  propLogic63 _ _ _ fact15 Shared03.fact658 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact48 : ¬(PrespectralSpace (sp48)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact49 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic63 _ _ _ Shared03.fact1015 Shared03.fact647 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic54 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact51 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact670 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(Finite (sp48)) :=
  propLogic55 _ _ _ Shared03.fact654 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(Countable (sp48)) :=
  propLogic55 _ _ _ Shared03.fact652 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : ¬(FirstCountableTopology (sp48)) :=
  propLogic55 _ _ _ Shared03.fact655 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact55 : ¬(SecondCountableTopology (sp48)) :=
  propLogic55 _ _ _ Shared03.fact660 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : ¬(BaireSpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact644 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact57 : T0Space (sp48) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared03.fact663 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic55 _ _ _ Shared00.fact553 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact59 : ¬(T1Space (sp47)) :=
  propLogic55 _ _ _ Shared00.fact556 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic55 _ _ _ Shared00.fact547 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact61 : ¬(T2Space (sp47)) :=
  propLogic55 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact62 : TopologyByExample.DSpace (sp47) :=
  propLogic63 _ _ _ Shared03.fact1024 Shared00.fact540 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic55 _ _ _ Shared00.fact559 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic55 _ _ _ Shared00.fact552 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic55 _ _ _ Shared00.fact528 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact66 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic55 _ _ _ Shared00.fact549 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic55 _ _ _ Shared00.fact529 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic55 _ _ _ Shared00.fact531 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact69 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic63 _ _ _ fact12 Shared00.fact536 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact70 : CompactSpace (sp47) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared00.fact534 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact71 : LocallyCompactSpace (sp47) :=
  propLogic63 _ _ _ fact15 Shared00.fact548 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact72 : ¬(PrespectralSpace (sp47)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact73 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic63 _ _ _ Shared03.fact1015 Shared00.fact533 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic54 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic55 _ _ _ Shared00.fact562 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact76 : ¬(Finite (sp47)) :=
  propLogic55 _ _ _ Shared00.fact544 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact77 : ¬(Countable (sp47)) :=
  propLogic55 _ _ _ Shared00.fact538 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact78 : ¬(FirstCountableTopology (sp47)) :=
  propLogic55 _ _ _ Shared00.fact545 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact79 : ¬(SecondCountableTopology (sp47)) :=
  propLogic55 _ _ _ Shared00.fact551 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact80 : ¬(BaireSpace (sp47)) :=
  propLogic55 _ _ _ Shared00.fact530 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact81 : T0Space (sp47) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared00.fact554 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact82 : TopologyByExample.TDSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact1028 Shared03.fact272 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact83 : T1Space (sp59) :=
  propLogic64 _ _ _ Shared03.fact1031 Shared03.fact257 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact84 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact435 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact85 : ¬(T2Space (sp59)) :=
  propLogic41 _ _ _ Shared03.fact447 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : TopologyByExample.DSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact1024 Shared03.fact258 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact269 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact270 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic41 _ _ _ Shared03.fact241 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact265 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact244 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact243 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic64 _ _ _ fact12 Shared03.fact255 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : CompactSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact1016 Shared03.fact444 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : LocallyCompactSpace (sp59) :=
  propLogic64 _ _ _ fact15 Shared03.fact254 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : ¬(PrespectralSpace (sp59)) :=
  propLogic44 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact1015 Shared03.fact250 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic44 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact99 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact451 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : ¬(Finite (sp59)) :=
  propLogic41 _ _ _ Shared03.fact260 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact101 : ¬(Countable (sp59)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(FirstCountableTopology (sp59)) :=
  propLogic41 _ _ _ Shared03.fact240 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact103 : ¬(SecondCountableTopology (sp59)) :=
  propLogic41 _ _ _ Shared03.fact267 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : ¬(BaireSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact246 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact105 : T0Space (sp59) :=
  propLogic64 _ _ _ Shared03.fact1030 Shared03.fact274 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic54 _ _ _ Shared02.fact728 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(T1Space (sp22)) :=
  propLogic54 _ _ _ Shared01.fact245 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic54 _ _ _ Shared01.fact244 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(T2Space (sp22)) :=
  propLogic54 _ _ _ Shared01.fact246 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic55 _ _ _ Shared02.fact769 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic54 _ _ _ Shared02.fact725 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic54 _ _ _ Shared02.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic54 _ _ _ Shared02.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic55 _ _ _ Shared02.fact777 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic54 _ _ _ Shared02.fact692 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic54 _ _ _ Shared02.fact691 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic54 _ _ _ Shared02.fact697 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(CompactSpace (sp22)) :=
  propLogic54 _ _ _ Shared02.fact715 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic54 _ _ _ Shared02.fact698 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(PrespectralSpace (sp22)) :=
  propLogic54 _ _ _ Shared02.fact699 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic55 _ _ _ Shared02.fact762 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic54 _ _ _ Shared02.fact716 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic54 _ _ _ Shared01.fact248 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact124 : ¬(Finite (sp22)) :=
  propLogic54 _ _ _ Shared02.fact711 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact125 : Countable (sp22) :=
  propLogic63 _ _ _ Shared02.fact689 Shared02.fact768 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : ¬(FirstCountableTopology (sp22)) :=
  propLogic54 _ _ _ Shared02.fact686 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact127 : ¬(SecondCountableTopology (sp22)) :=
  propLogic54 _ _ _ Shared02.fact690 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact128 : ¬(BaireSpace (sp22)) :=
  propLogic54 _ _ _ Shared01.fact243 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact129 : T0Space (sp22) :=
  propLogic63 _ _ _ Shared02.fact731 Shared02.fact781 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact130 : ¬(TopologyByExample.TDSpace (sp53)) :=
  have _h264 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h265 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact728 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact131 : ¬(T1Space (sp53)) :=
  have _h268 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h269 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact245 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact132 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h272 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h273 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic59 _ _ _ Shared01.fact244 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact133 : ¬(T2Space (sp53)) :=
  have _h276 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h277 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact246 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact134 : TopologyByExample.DSpace (sp53) :=
  propLogic26 _ _ _ Shared03.fact841 Shared02.fact709 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact135 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  have _h282 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h283 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic80 _ _ _ _ _ Shared02.fact725 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact136 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  have _h286 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h287 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact726 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact137 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h290 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h291 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact687 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact138 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h294 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h295 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic60 _ _ _ _ _ Shared02.fact776 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact139 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h298 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h299 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact692 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact140 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h302 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h303 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact691 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact141 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  have _h306 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h307 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact697 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact142 : ¬(CompactSpace (sp53)) :=
  have _h310 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h311 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact715 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact143 : ¬(LocallyCompactSpace (sp53)) :=
  have _h314 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h315 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic59 _ _ _ Shared02.fact698 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact144 : ¬(PrespectralSpace (sp53)) :=
  have _h318 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h319 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact699 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact145 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h322 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h323 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic58 _ _ _ _ _ Shared03.fact827 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact146 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h326 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h327 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact716 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact147 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h330 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h331 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact248 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact148 : ¬(Finite (sp53)) :=
  have _h334 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h335 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact711 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact149 : Countable (sp53) :=
  propLogic26 _ _ _ Shared03.fact838 Shared02.fact689 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact150 : ¬(FirstCountableTopology (sp53)) :=
  have _h340 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic31 _ _ Shared02.fact686 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact151 : ¬(SecondCountableTopology (sp53)) :=
  have _h343 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic31 _ _ Shared02.fact690 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact152 : ¬(BaireSpace (sp53)) :=
  have _h346 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h347 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic81 _ _ _ _ _ _ _ Shared01.fact243 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact153 : T0Space (sp53) :=
  propLogic26 _ _ _ Shared03.fact851 Shared02.fact731 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact154 : TopologyByExample.TDSpace (sp37) :=
  propLogic65 _ _ _ Shared02.fact811 Shared03.fact850 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp42)))
private theorem fact155 : T1Space (sp37) :=
  propLogic65 _ _ _ Shared02.fact618 Shared03.fact853 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp42)))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic66 _ _ _ Shared03.fact844 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact157 : ¬(T2Space (sp37)) :=
  propLogic66 _ _ _ Shared03.fact854 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp42)))
private theorem fact158 : TopologyByExample.DSpace (sp37) :=
  propLogic65 _ _ _ Shared02.fact803 Shared03.fact842 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact159 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic66 _ _ _ Shared03.fact855 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp42)))
private theorem fact160 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic66 _ _ _ Shared03.fact848 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp42)))
private theorem fact161 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic66 _ _ _ Shared03.fact823 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp42)))
private theorem fact162 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic66 _ _ _ Shared03.fact846 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp42)))
private theorem fact163 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic66 _ _ _ Shared03.fact824 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact164 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic66 _ _ _ Shared03.fact826 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact165 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic67 _ _ _ Shared02.fact800 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact166 : ¬(CompactSpace (sp37)) :=
  propLogic67 _ _ _ Shared02.fact808 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact167 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic67 _ _ _ Shared02.fact603 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact168 : ¬(PrespectralSpace (sp37)) :=
  propLogic67 _ _ _ Shared02.fact797 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp42)))
private theorem fact169 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic66 _ _ _ Shared03.fact828 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp42)))
private theorem fact170 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h385 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h386 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic54 _ _ _ Shared00.fact1024 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact171 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic66 _ _ _ fact170 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp42)))
private theorem fact172 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic66 _ _ _ Shared03.fact856 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp42)))
private theorem fact173 : ¬(Finite (sp42)) :=
  have _h393 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h394 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic55 _ _ _ Shared03.fact260 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact174 : ¬(Finite (sp37)) :=
  propLogic66 _ _ _ fact173 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp42)))
private theorem fact175 : Countable (sp37) :=
  propLogic65 _ _ _ Shared02.fact598 Shared03.fact839 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact176 : ¬(FirstCountableTopology (sp37)) :=
  propLogic66 _ _ _ Shared03.fact843 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact177 : ¬(SecondCountableTopology (sp37)) :=
  propLogic66 _ _ _ Shared03.fact847 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact178 : ¬(BaireSpace (sp37)) :=
  propLogic66 _ _ _ Shared03.fact825 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp42)))
private theorem fact179 : T0Space (sp37) :=
  propLogic65 _ _ _ Shared02.fact632 Shared03.fact852 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp42)))
private theorem fact180 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic79 _ _ fact106 («conditional_rule.open-extension-t-d» (X := (sp22)))
private theorem fact181 : ¬(T1Space (sp9)) :=
  have h411 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h411
  have _h410 : Nonempty (sp22) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact182 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have h415 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h415
  have _h414 : Nonempty (sp22) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact183 : ¬(T2Space (sp9)) :=
  have h419 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h419
  have _h418 : Nonempty (sp22) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact184 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic79 _ _ fact110 («conditional_rule.open-extension-d-space» (X := (sp22)))
private theorem fact185 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic79 _ _ fact111 («conditional_rule.open-extension-well-filtered» (X := (sp22)))
private theorem fact186 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic79 _ _ fact112 («conditional_rule.open-extension-sober» (X := (sp22)))
private theorem fact187 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic79 _ _ fact113 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact188 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic79 _ _ fact114 («conditional_rule.open-extension-scott» (X := (sp22)))
private theorem fact189 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic79 _ _ fact115 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact190 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic79 _ _ fact116 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact191 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic79 _ _ fact117 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact192 : CompactSpace (sp9) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp22)))
private theorem fact193 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic79 _ _ fact119 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact194 : ¬(PrespectralSpace (sp9)) :=
  propLogic79 _ _ fact120 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact195 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic79 _ _ fact121 («conditional_rule.open-extension-coherent» (X := (sp22)))
private theorem fact196 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic79 _ _ fact122 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact197 : ¬(ZeroDimensionalSpace (sp9)) :=
  have h449 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h449
  have _h448 : Nonempty (sp22) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact198 : ¬(Finite (sp9)) :=
  propLogic79 _ _ fact124 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact199 : Countable (sp9) :=
  propLogic69 _ _ fact125 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact200 : ¬(FirstCountableTopology (sp9)) :=
  propLogic79 _ _ fact126 («conditional_rule.open-extension-first-countable» (X := (sp22)))
private theorem fact201 : ¬(SecondCountableTopology (sp9)) :=
  propLogic79 _ _ fact127 («conditional_rule.open-extension-second-countable» (X := (sp22)))
private theorem fact202 : ¬(BaireSpace (sp9)) :=
  propLogic79 _ _ fact128 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact203 : T0Space (sp9) :=
  propLogic69 _ _ fact129 («conditional_rule.open-extension-t0» (X := (sp22)))
private theorem fact204 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic79 _ _ fact130 («conditional_rule.open-extension-t-d» (X := (sp53)))
private theorem fact205 : ¬(T1Space (sp30)) :=
  have h467 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h467
  have h468 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h468
  have _h466 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact206 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h472 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h472
  have h473 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h473
  have _h471 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact207 : ¬(T2Space (sp30)) :=
  have h477 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h477
  have h478 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h478
  have _h476 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact208 : TopologyByExample.DSpace (sp30) :=
  propLogic69 _ _ fact134 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact209 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic79 _ _ fact135 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact210 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic79 _ _ fact136 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact211 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic79 _ _ fact137 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact212 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic79 _ _ fact138 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact213 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic79 _ _ fact139 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact214 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic79 _ _ fact140 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact215 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic79 _ _ fact141 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact216 : CompactSpace (sp30) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact217 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic79 _ _ fact143 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact218 : ¬(PrespectralSpace (sp30)) :=
  propLogic79 _ _ fact144 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact219 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic79 _ _ fact145 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact220 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic79 _ _ fact146 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h508 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h508
  have h509 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h509
  have _h507 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact222 : ¬(Finite (sp30)) :=
  propLogic79 _ _ fact148 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact223 : Countable (sp30) :=
  propLogic69 _ _ fact149 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact224 : ¬(FirstCountableTopology (sp30)) :=
  propLogic79 _ _ fact150 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact225 : ¬(SecondCountableTopology (sp30)) :=
  propLogic79 _ _ fact151 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact226 : ¬(BaireSpace (sp30)) :=
  propLogic79 _ _ fact152 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact227 : T0Space (sp30) :=
  propLogic69 _ _ fact153 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact228 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic54 _ _ _ Shared02.fact354 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact229 : ¬(T1Space (sp11)) :=
  propLogic54 _ _ _ Shared01.fact765 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact230 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic54 _ _ _ Shared00.fact725 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact231 : ¬(T2Space (sp11)) :=
  propLogic54 _ _ _ Shared00.fact731 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact232 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic54 _ _ _ Shared02.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact233 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic54 _ _ _ Shared02.fact349 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact234 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic54 _ _ _ Shared02.fact350 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact235 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic54 _ _ _ Shared00.fact712 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact236 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact933 Shared02.fact665 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact237 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic63 _ _ _ Shared00.fact727 fact236 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact238 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic54 _ _ _ Shared00.fact714 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact239 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact503 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact240 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic55 _ _ _ fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact241 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact518 Shared02.fact654 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact242 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic63 _ _ _ Shared01.fact743 fact241 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact243 : ¬(CompactSpace (sp11)) :=
  propLogic54 _ _ _ Shared01.fact737 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact244 : LocallyCompactSpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact508 Shared02.fact663 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact245 : LocallyCompactSpace (sp11) :=
  propLogic63 _ _ _ Shared01.fact742 fact244 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact246 : ¬(PrespectralSpace (sp11)) :=
  propLogic54 _ _ _ Shared01.fact739 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact247 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic66 _ _ _ Shared02.fact648 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact248 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic55 _ _ _ fact247 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact249 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic54 _ _ _ Shared00.fact726 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic54 _ _ _ Shared00.fact732 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact251 : ¬(Finite (sp11)) :=
  propLogic54 _ _ _ Shared00.fact722 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact252 : ¬(Countable (sp11)) :=
  propLogic54 _ _ _ Shared00.fact711 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact253 : FirstCountableTopology (sp33) :=
  propLogic65 _ _ _ Shared02.fact522 Shared02.fact660 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact254 : FirstCountableTopology (sp11) :=
  propLogic63 _ _ _ Shared01.fact750 fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact255 : ¬(SecondCountableTopology (sp33)) :=
  propLogic66 _ _ _ Shared02.fact666 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact256 : ¬(SecondCountableTopology (sp11)) :=
  propLogic55 _ _ _ fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact257 : ¬(BaireSpace (sp11)) :=
  propLogic54 _ _ _ Shared01.fact733 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact258 : T0Space (sp33) :=
  propLogic65 _ _ _ Shared02.fact499 Shared02.fact672 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact259 : T0Space (sp11) :=
  propLogic63 _ _ _ Shared02.fact348 fact258 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp33)))
private theorem fact260 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic79 _ _ fact228 («conditional_rule.open-extension-t-d» (X := (sp11)))
private theorem fact261 : ¬(T1Space (sp1)) :=
  have h591 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h591
  have _h590 : Nonempty (sp11) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp11)))
private theorem fact262 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have h595 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h595
  have _h594 : Nonempty (sp11) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp11)))
private theorem fact263 : ¬(T2Space (sp1)) :=
  have h599 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h599
  have _h598 : Nonempty (sp11) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp11)))
private theorem fact264 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic79 _ _ fact232 («conditional_rule.open-extension-d-space» (X := (sp11)))
private theorem fact265 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic79 _ _ fact233 («conditional_rule.open-extension-well-filtered» (X := (sp11)))
private theorem fact266 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic79 _ _ fact234 («conditional_rule.open-extension-sober» (X := (sp11)))
private theorem fact267 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic79 _ _ fact235 («conditional_rule.open-extension-alexandrov» (X := (sp11)))
private theorem fact268 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic69 _ _ fact237 («conditional_rule.open-extension-scott» (X := (sp11)))
private theorem fact269 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic79 _ _ fact238 («conditional_rule.open-extension-b-space» (X := (sp11)))
private theorem fact270 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic79 _ _ fact240 («conditional_rule.open-extension-c-space» (X := (sp11)))
private theorem fact271 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic69 _ _ fact242 («conditional_rule.open-extension-core-compact» (X := (sp11)))
private theorem fact272 : CompactSpace (sp1) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp11)))
private theorem fact273 : LocallyCompactSpace (sp1) :=
  propLogic69 _ _ fact245 («conditional_rule.open-extension-locally-compact» (X := (sp11)))
private theorem fact274 : ¬(PrespectralSpace (sp1)) :=
  propLogic79 _ _ fact246 («conditional_rule.open-extension-compact-open-basis» (X := (sp11)))
private theorem fact275 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic79 _ _ fact248 («conditional_rule.open-extension-coherent» (X := (sp11)))
private theorem fact276 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic79 _ _ fact249 («conditional_rule.open-extension-noetherian» (X := (sp11)))
private theorem fact277 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h629 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h629
  have _h628 : Nonempty (sp11) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact278 : ¬(Finite (sp1)) :=
  propLogic79 _ _ fact251 («conditional_rule.open-extension-finite» (X := (sp11)))
private theorem fact279 : ¬(Countable (sp1)) :=
  propLogic79 _ _ fact252 («conditional_rule.open-extension-countable» (X := (sp11)))
private theorem fact280 : FirstCountableTopology (sp1) :=
  propLogic69 _ _ fact254 («conditional_rule.open-extension-first-countable» (X := (sp11)))
private theorem fact281 : ¬(SecondCountableTopology (sp1)) :=
  propLogic79 _ _ fact256 («conditional_rule.open-extension-second-countable» (X := (sp11)))
private theorem fact282 : ¬(BaireSpace (sp1)) :=
  propLogic79 _ _ fact257 («conditional_rule.open-extension-baire» (X := (sp11)))
private theorem fact283 : T0Space (sp1) :=
  propLogic69 _ _ fact259 («conditional_rule.open-extension-t0» (X := (sp11)))
private theorem fact284 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact500 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact285 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic55 _ _ _ fact284 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact286 : ¬(T1Space (sp12)) :=
  propLogic54 _ _ _ Shared03.fact526 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact287 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic54 _ _ _ Shared02.fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact288 : ¬(T2Space (sp12)) :=
  propLogic54 _ _ _ Shared02.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact289 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic54 _ _ _ Shared03.fact504 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact290 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic54 _ _ _ Shared03.fact520 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact291 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic54 _ _ _ Shared03.fact521 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact292 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic67 _ _ _ Shared02.fact501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact293 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic55 _ _ _ fact292 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact294 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact921 fact236 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact295 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact504 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact296 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic55 _ _ _ fact295 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact297 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic55 _ _ _ fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact298 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact500 fact241 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact299 : ¬(CompactSpace (sp33)) :=
  propLogic66 _ _ _ Shared02.fact649 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact300 : ¬(CompactSpace (sp12)) :=
  propLogic55 _ _ _ fact299 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact301 : LocallyCompactSpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact499 fact244 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact302 : PrespectralSpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact507 Shared02.fact651 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact303 : PrespectralSpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact496 fact302 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact304 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic55 _ _ _ fact247 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact305 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic66 _ _ _ Shared02.fact664 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact306 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic55 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact307 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic54 _ _ _ Shared02.fact266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact308 : ¬(Finite (sp12)) :=
  propLogic54 _ _ _ Shared02.fact254 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact309 : ¬(Countable (sp33)) :=
  propLogic66 _ _ _ Shared02.fact655 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact310 : ¬(Countable (sp12)) :=
  propLogic55 _ _ _ fact309 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact311 : FirstCountableTopology (sp12) :=
  propLogic63 _ _ _ Shared03.fact508 fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact312 : ¬(SecondCountableTopology (sp12)) :=
  propLogic55 _ _ _ fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact313 : ¬(BaireSpace (sp12)) :=
  propLogic54 _ _ _ Shared03.fact489 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact314 : T0Space (sp12) :=
  propLogic63 _ _ _ Shared03.fact519 fact258 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp33)))
private theorem fact315 : TopologyByExample.TDSpace (sp31) :=
  propLogic63 _ _ _ Shared03.fact1028 Shared03.fact572 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(T1Space (sp31)) :=
  propLogic55 _ _ _ Shared03.fact575 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic55 _ _ _ Shared03.fact564 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : ¬(T2Space (sp31)) :=
  propLogic55 _ _ _ Shared03.fact577 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic55 _ _ _ Shared03.fact555 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic55 _ _ _ Shared03.fact578 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic55 _ _ _ Shared03.fact570 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : ¬(AlexandrovDiscrete Circle) :=
  propLogic16 _ _ _ Shared03.fact1022 Shared03.fact1018 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Circle)))
private theorem fact323 : ¬(AlexandrovDiscrete (Circle × Circle)) :=
  have _h723 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h724 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic88 _ _ fact322 («conditional_rule.product-alexandrov» (X := (Circle)) (Y := (Circle)))
private theorem fact324 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic54 _ _ _ fact323 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic55 _ _ _ Shared03.fact566 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact326 : ¬(TopologyByExample.BSpace Circle) :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Circle)))
private theorem fact327 : ¬(TopologyByExample.BSpace (Circle × Circle)) :=
  have _h733 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h734 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic88 _ _ fact326 («conditional_rule.product-b-space» (X := (Circle)) (Y := (Circle)))
private theorem fact328 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic54 _ _ _ fact327 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : ¬(TopologyByExample.CSpace Circle) :=
  propLogic10 _ _ _ Shared03.fact1027 fact322 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Circle)))
private theorem fact330 : ¬(TopologyByExample.CSpace (Circle × Circle)) :=
  have _h741 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h742 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic88 _ _ fact329 («conditional_rule.product-c-space» (X := (Circle)) (Y := (Circle)))
private theorem fact331 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic54 _ _ _ fact330 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic63 _ _ _ fact12 Shared03.fact550 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact333 : CompactSpace (sp31) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared03.fact545 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : LocallyCompactSpace (sp31) :=
  propLogic63 _ _ _ fact15 Shared03.fact565 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : ¬(PrespectralSpace (sp31)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic63 _ _ _ Shared03.fact1015 Shared03.fact543 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact337 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic54 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact338 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic55 _ _ _ Shared03.fact585 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact339 : ¬(Finite (sp31)) :=
  propLogic55 _ _ _ Shared03.fact559 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact340 : ¬(Countable (sp31)) :=
  propLogic55 _ _ _ Shared03.fact553 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact341 : FirstCountableTopology (Circle × Circle) :=
  propLogic90 _ _ fact23 fact23 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact342 : FirstCountableTopology (sp31) :=
  propLogic63 _ _ _ fact341 Shared03.fact561 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(SecondCountableTopology (sp31)) :=
  propLogic55 _ _ _ Shared03.fact568 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact344 : ¬(BaireSpace (sp31)) :=
  propLogic55 _ _ _ Shared03.fact537 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact345 : T0Space (sp31) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared03.fact573 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact346 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact937 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact347 : ¬(T1Space (sp51)) :=
  propLogic44 _ _ _ Shared03.fact526 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact348 : ¬(T1Space (sp34)) :=
  propLogic66 _ _ _ fact347 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic44 _ _ _ Shared02.fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic66 _ _ _ fact349 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact351 : ¬(T2Space (sp51)) :=
  propLogic44 _ _ _ Shared02.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact352 : ¬(T2Space (sp34)) :=
  propLogic66 _ _ _ fact351 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact353 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact930 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact354 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact939 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact355 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact936 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact356 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic66 _ _ _ Shared02.fact921 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact357 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic65 _ _ _ Shared03.fact897 Shared02.fact934 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact358 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact922 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact359 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact924 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact360 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic65 _ _ _ Shared03.fact883 Shared02.fact929 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact361 : ¬(CompactSpace (sp34)) :=
  propLogic67 _ _ _ Shared03.fact877 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact362 : LocallyCompactSpace (sp34) :=
  propLogic65 _ _ _ Shared03.fact882 Shared02.fact932 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact363 : PrespectralSpace (sp34) :=
  propLogic65 _ _ _ Shared02.fact106 Shared02.fact928 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact364 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic65 _ _ _ Shared03.fact873 Shared02.fact926 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact365 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic67 _ _ _ Shared03.fact893 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic44 _ _ _ Shared02.fact266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact367 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic66 _ _ _ fact366 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact368 : ¬(Finite (sp34)) :=
  propLogic67 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact369 : ¬(Countable (sp34)) :=
  propLogic67 _ _ _ Shared03.fact885 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact370 : FirstCountableTopology (sp34) :=
  propLogic65 _ _ _ Shared02.fact114 Shared02.fact931 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact371 : ¬(SecondCountableTopology (sp34)) :=
  propLogic67 _ _ _ Shared03.fact901 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact372 : ¬(BaireSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact923 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact373 : T0Space (sp34) :=
  propLogic65 _ _ _ Shared03.fact904 Shared02.fact938 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact374 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic67 _ _ _ Shared02.fact354 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact375 : ¬(T1Space (sp17)) :=
  propLogic67 _ _ _ Shared01.fact765 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact376 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic67 _ _ _ Shared00.fact725 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact377 : ¬(T2Space (sp17)) :=
  propLogic67 _ _ _ Shared00.fact731 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact378 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic67 _ _ _ Shared02.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact379 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic67 _ _ _ Shared02.fact349 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact380 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic67 _ _ _ Shared02.fact350 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact381 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic67 _ _ _ Shared00.fact712 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact382 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic64 _ _ _ Shared01.fact1166 Shared02.fact933 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact383 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic65 _ _ _ Shared00.fact727 fact382 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact384 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic67 _ _ _ Shared00.fact714 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact385 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic41 _ _ _ Shared02.fact503 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact386 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic66 _ _ _ fact385 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact387 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic64 _ _ _ Shared03.fact742 Shared02.fact518 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact388 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic65 _ _ _ Shared01.fact743 fact387 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact389 : ¬(CompactSpace (sp17)) :=
  propLogic67 _ _ _ Shared01.fact737 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact390 : LocallyCompactSpace (sp52) :=
  propLogic64 _ _ _ Shared03.fact741 Shared02.fact508 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact391 : LocallyCompactSpace (sp17) :=
  propLogic65 _ _ _ Shared01.fact742 fact390 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact392 : ¬(PrespectralSpace (sp17)) :=
  propLogic67 _ _ _ Shared01.fact739 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact393 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact735 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact394 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic66 _ _ _ fact393 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact395 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic67 _ _ _ Shared00.fact726 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact396 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic67 _ _ _ Shared00.fact732 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact397 : ¬(Finite (sp17)) :=
  propLogic67 _ _ _ Shared00.fact722 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact398 : ¬(Countable (sp17)) :=
  propLogic67 _ _ _ Shared00.fact711 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact399 : FirstCountableTopology (sp52) :=
  propLogic64 _ _ _ Shared03.fact750 Shared02.fact522 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact400 : FirstCountableTopology (sp17) :=
  propLogic65 _ _ _ Shared01.fact750 fact399 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact401 : SecondCountableTopology (sp52) :=
  propLogic64 _ _ _ Shared03.fact758 Shared02.fact521 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact402 : SecondCountableTopology (sp17) :=
  propLogic65 _ _ _ Shared01.fact749 fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact403 : ¬(BaireSpace (sp17)) :=
  propLogic67 _ _ _ Shared01.fact733 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact404 : T0Space (sp52) :=
  propLogic64 _ _ _ Shared03.fact763 Shared02.fact499 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact405 : T0Space (sp17) :=
  propLogic65 _ _ _ Shared02.fact348 fact404 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact406 : TopologyByExample.TDSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact1028 Shared01.fact565 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact407 : ¬(T1Space (sp38)) :=
  propLogic55 _ _ _ Shared01.fact568 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact408 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic55 _ _ _ Shared01.fact558 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact409 : ¬(T2Space (sp38)) :=
  propLogic55 _ _ _ Shared01.fact569 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact410 : TopologyByExample.DSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact1024 Shared01.fact555 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact411 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic55 _ _ _ Shared01.fact570 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact412 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic55 _ _ _ Shared01.fact564 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact413 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic55 _ _ _ Shared01.fact545 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact414 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic55 _ _ _ Shared01.fact561 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact415 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic55 _ _ _ Shared01.fact546 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact416 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic55 _ _ _ Shared01.fact548 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact417 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic63 _ _ _ fact12 Shared01.fact552 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact418 : CompactSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared01.fact550 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact419 : LocallyCompactSpace (sp38) :=
  propLogic63 _ _ _ fact15 Shared01.fact559 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact420 : ¬(PrespectralSpace (sp38)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact421 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic55 _ _ _ Shared01.fact549 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact422 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic55 _ _ _ Shared01.fact560 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact423 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic55 _ _ _ Shared01.fact571 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact424 : ¬(Finite (sp38)) :=
  propLogic55 _ _ _ Shared01.fact556 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact425 : ¬(Countable (sp38)) :=
  propLogic54 _ _ _ Shared03.fact1021 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact426 : FirstCountableTopology (sp38) :=
  propLogic63 _ _ _ fact341 Shared01.fact557 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact427 : TopologicalSpace.SeparableSpace Circle :=
  propLogic14 _ _ _ Shared03.fact1007 Shared03.fact1002 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
private theorem fact428 : SecondCountableTopology Circle :=
  propLogic18 _ _ _ Shared03.fact1004 fact427 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
private theorem fact429 : SecondCountableTopology (Circle × Circle) :=
  propLogic90 _ _ fact428 fact428 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact430 : SecondCountableTopology (sp38) :=
  propLogic63 _ _ _ fact429 Shared01.fact563 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact431 : ¬(BaireSpace (sp38)) :=
  propLogic55 _ _ _ Shared01.fact547 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact432 : T0Space (sp38) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared01.fact566 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact433 : TopologyByExample.TDSpace (sp40) :=
  propLogic63 _ _ _ Shared03.fact1028 Shared02.fact549 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact434 : T1Space (sp40) :=
  propLogic63 _ _ _ Shared03.fact1031 Shared02.fact551 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact435 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic55 _ _ _ Shared02.fact543 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact436 : ¬(T2Space (sp40)) :=
  propLogic55 _ _ _ Shared02.fact552 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact437 : TopologyByExample.DSpace (sp40) :=
  propLogic63 _ _ _ Shared03.fact1024 Shared02.fact540 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact438 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic55 _ _ _ Shared02.fact553 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact439 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic55 _ _ _ Shared02.fact548 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact440 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic55 _ _ _ Shared02.fact530 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact441 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic55 _ _ _ Shared02.fact546 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact442 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic55 _ _ _ Shared02.fact531 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact443 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic55 _ _ _ Shared02.fact533 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact444 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic63 _ _ _ fact12 Shared02.fact538 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact445 : CompactSpace (sp40) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared02.fact536 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : LocallyCompactSpace (sp40) :=
  propLogic63 _ _ _ fact15 Shared02.fact544 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact447 : ¬(PrespectralSpace (sp40)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic55 _ _ _ Shared02.fact534 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact449 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic55 _ _ _ Shared02.fact545 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic55 _ _ _ Shared02.fact554 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact451 : ¬(Finite (sp40)) :=
  propLogic55 _ _ _ Shared02.fact541 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact452 : ¬(Countable (sp40)) :=
  propLogic55 _ _ _ Shared02.fact539 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact453 : FirstCountableTopology (sp40) :=
  propLogic63 _ _ _ fact341 Shared02.fact542 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact454 : SecondCountableTopology (sp40) :=
  propLogic63 _ _ _ fact429 Shared02.fact547 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact455 : ¬(BaireSpace (sp40)) :=
  propLogic55 _ _ _ Shared02.fact532 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact456 : T0Space (sp40) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared02.fact550 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic79 _ _ fact374 («conditional_rule.open-extension-t-d» (X := (sp17)))
private theorem fact458 : ¬(T1Space (sp7)) :=
  have h999 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h999
  have _h998 : Nonempty (sp17) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact459 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have h1003 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1003
  have _h1002 : Nonempty (sp17) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact460 : ¬(T2Space (sp7)) :=
  have h1007 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1007
  have _h1006 : Nonempty (sp17) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact461 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic79 _ _ fact378 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact462 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic79 _ _ fact379 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact463 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic79 _ _ fact380 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact464 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic79 _ _ fact381 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact465 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic69 _ _ fact383 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact466 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic79 _ _ fact384 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact467 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic79 _ _ fact386 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact468 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic69 _ _ fact388 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact469 : CompactSpace (sp7) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact470 : LocallyCompactSpace (sp7) :=
  propLogic69 _ _ fact391 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact471 : ¬(PrespectralSpace (sp7)) :=
  propLogic79 _ _ fact392 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact472 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic79 _ _ fact394 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact473 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic79 _ _ fact395 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact474 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h1037 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1037
  have _h1036 : Nonempty (sp17) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact475 : ¬(Finite (sp7)) :=
  propLogic79 _ _ fact397 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact476 : ¬(Countable (sp7)) :=
  propLogic79 _ _ fact398 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact477 : FirstCountableTopology (sp7) :=
  propLogic69 _ _ fact400 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact478 : SecondCountableTopology (sp7) :=
  propLogic69 _ _ fact402 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact479 : ¬(BaireSpace (sp7)) :=
  propLogic79 _ _ fact403 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact480 : T0Space (sp7) :=
  propLogic69 _ _ fact405 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact481 : ¬(T1Space (sp46)) :=
  propLogic44 _ _ _ Shared01.fact765 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact482 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic44 _ _ _ Shared00.fact725 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact483 : ¬(T2Space (sp46)) :=
  propLogic44 _ _ _ Shared00.fact731 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact484 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic44 _ _ _ Shared00.fact726 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact485 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic44 _ _ _ Shared00.fact732 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact486 : ¬(Finite (sp46)) :=
  propLogic44 _ _ _ Shared00.fact722 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact487 : ¬(Countable (sp46)) :=
  propLogic44 _ _ _ Shared00.fact711 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact488 : SecondCountableTopology (sp46) :=
  propLogic64 _ _ _ Shared01.fact749 Shared02.fact521 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact489 : TopologyByExample.TDSpace (sp63) :=
  propLogic64 _ _ _ Shared03.fact1028 Shared03.fact523 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact490 : ¬(T1Space (sp63)) :=
  propLogic41 _ _ _ Shared03.fact526 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact491 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact256 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : ¬(T2Space (sp63)) :=
  propLogic41 _ _ _ Shared02.fact264 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact504 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact520 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact521 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact496 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic44 _ _ _ fact323 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(TopologyByExample.ScottTopologySpace Circle) :=
  propLogic10 _ _ _ Shared03.fact1027 fact322 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (Circle)))
private theorem fact498 : ¬(TopologyByExample.ScottTopologySpace (Circle × Circle)) :=
  have _h1087 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1088 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic91 _ _ _ fact497 («conditional_rule.product-scott-transfers» (X := (Circle)) (Y := (Circle)))
private theorem fact499 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic44 _ _ _ fact498 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic44 _ _ _ fact327 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic44 _ _ _ fact330 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic64 _ _ _ fact12 Shared03.fact500 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : CompactSpace (sp63) :=
  propLogic64 _ _ _ Shared03.fact1016 Shared03.fact494 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : LocallyCompactSpace (sp63) :=
  propLogic64 _ _ _ fact15 Shared03.fact499 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact505 : ¬(PrespectralSpace (sp63)) :=
  propLogic44 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic64 _ _ _ Shared03.fact1015 Shared02.fact247 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic44 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic41 _ _ _ Shared02.fact266 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : ¬(Finite (sp63)) :=
  propLogic41 _ _ _ Shared02.fact254 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : ¬(Countable (sp63)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact511 : FirstCountableTopology (sp63) :=
  propLogic64 _ _ _ fact341 Shared03.fact508 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : SecondCountableTopology (sp63) :=
  propLogic64 _ _ _ fact429 Shared03.fact517 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : ¬(BaireSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact489 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : T0Space (sp63) :=
  propLogic64 _ _ _ Shared03.fact1030 Shared03.fact519 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact515 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact631 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact516 : ¬(T1Space (sp44)) :=
  propLogic55 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact624 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : ¬(T2Space (sp44)) :=
  propLogic55 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : TopologyByExample.DSpace (sp44) :=
  propLogic63 _ _ _ Shared03.fact1024 Shared03.fact615 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact520 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact638 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact522 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic55 _ _ _ Shared03.fact590 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact628 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact524 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact597 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact525 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact603 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic63 _ _ _ fact12 Shared03.fact613 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : CompactSpace (sp44) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared03.fact608 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact528 : LocallyCompactSpace (sp44) :=
  propLogic63 _ _ _ fact15 Shared03.fact625 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : ¬(PrespectralSpace (sp44)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic63 _ _ _ Shared03.fact1015 Shared03.fact606 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic54 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(Finite (sp44)) :=
  propLogic55 _ _ _ Shared03.fact619 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : ¬(Countable (sp44)) :=
  propLogic54 _ _ _ Shared03.fact1021 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : FirstCountableTopology (sp44) :=
  propLogic63 _ _ _ fact341 Shared03.fact622 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : SecondCountableTopology (sp44) :=
  propLogic63 _ _ _ fact429 Shared03.fact629 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(BaireSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact602 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : T0Space (sp44) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared03.fact633 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : TopologyByExample.TDSpace (sp65) :=
  propLogic64 _ _ _ Shared03.fact1028 Shared03.fact626 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact540 : T1Space (sp65) :=
  propLogic64 _ _ _ Shared03.fact1031 Shared03.fact591 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact541 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic41 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact542 : ¬(T2Space (sp65)) :=
  propLogic41 _ _ _ Shared03.fact636 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact543 : TopologyByExample.DSpace (sp65) :=
  propLogic64 _ _ _ Shared03.fact1024 Shared03.fact592 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact544 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic41 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact545 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic41 _ _ _ Shared03.fact594 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact546 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic41 _ _ _ Shared03.fact589 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact547 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic41 _ _ _ Shared03.fact627 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact548 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic41 _ _ _ Shared03.fact596 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact549 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic41 _ _ _ Shared03.fact595 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact550 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic64 _ _ _ fact12 Shared03.fact612 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact551 : CompactSpace (sp65) :=
  propLogic64 _ _ _ Shared03.fact1016 Shared03.fact607 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact552 : LocallyCompactSpace (sp65) :=
  propLogic64 _ _ _ fact15 Shared03.fact611 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact553 : ¬(PrespectralSpace (sp65)) :=
  propLogic44 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact554 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic64 _ _ _ Shared03.fact1015 Shared02.fact286 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact555 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic44 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact556 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic41 _ _ _ Shared03.fact640 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact557 : ¬(Finite (sp65)) :=
  propLogic41 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact558 : ¬(Countable (sp65)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact559 : FirstCountableTopology (sp65) :=
  propLogic64 _ _ _ fact341 Shared03.fact621 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact560 : SecondCountableTopology (sp65) :=
  propLogic64 _ _ _ fact429 Shared03.fact620 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact561 : ¬(BaireSpace (sp65)) :=
  propLogic41 _ _ _ Shared03.fact601 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : T0Space (sp65) :=
  propLogic64 _ _ _ Shared03.fact1030 Shared03.fact632 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact563 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic79 _ _ Shared00.fact982 («conditional_rule.open-extension-t-d» (X := (sp46)))
private theorem fact564 : ¬(T1Space (sp27)) :=
  have h1221 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1221
  have _h1220 : Nonempty (sp46) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact565 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have h1225 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1225
  have _h1224 : Nonempty (sp46) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact566 : ¬(T2Space (sp27)) :=
  have h1229 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1229
  have _h1228 : Nonempty (sp46) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact567 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic79 _ _ Shared00.fact977 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact568 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic79 _ _ Shared00.fact984 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact569 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic79 _ _ Shared00.fact981 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact570 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic79 _ _ Shared00.fact968 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact571 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic69 _ _ Shared00.fact980 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact572 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic79 _ _ Shared00.fact969 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact573 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic79 _ _ Shared00.fact971 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact574 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic69 _ _ Shared00.fact976 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact575 : CompactSpace (sp27) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact576 : LocallyCompactSpace (sp27) :=
  propLogic69 _ _ Shared00.fact979 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact577 : ¬(PrespectralSpace (sp27)) :=
  propLogic79 _ _ Shared00.fact975 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact578 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic69 _ _ Shared00.fact973 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact579 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic79 _ _ fact484 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact580 : ¬(ZeroDimensionalSpace (sp27)) :=
  have h1259 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1259
  have _h1258 : Nonempty (sp46) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact581 : ¬(Finite (sp27)) :=
  propLogic79 _ _ fact486 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact582 : ¬(Countable (sp27)) :=
  propLogic79 _ _ fact487 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact583 : FirstCountableTopology (sp27) :=
  propLogic69 _ _ Shared00.fact978 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact584 : SecondCountableTopology (sp27) :=
  propLogic69 _ _ fact488 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact585 : ¬(BaireSpace (sp27)) :=
  propLogic79 _ _ Shared00.fact970 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact586 : T0Space (sp27) :=
  propLogic69 _ _ Shared00.fact983 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact587 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact500 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact588 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic55 _ _ _ fact587 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact589 : ¬(T1Space (sp3)) :=
  propLogic54 _ _ _ Shared03.fact526 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact590 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic54 _ _ _ Shared02.fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact591 : ¬(T2Space (sp3)) :=
  propLogic54 _ _ _ Shared02.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact592 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact504 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact593 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact520 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact594 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact521 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact595 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic67 _ _ _ Shared02.fact501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact596 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic55 _ _ _ fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact597 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic65 _ _ _ Shared02.fact933 Shared01.fact641 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact598 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic63 _ _ _ Shared03.fact921 fact597 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact599 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact504 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact600 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic55 _ _ _ fact599 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact601 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact503 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic55 _ _ _ fact601 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact603 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic65 _ _ _ Shared02.fact518 Shared01.fact623 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact604 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic63 _ _ _ Shared03.fact500 fact603 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact605 : ¬(CompactSpace (sp13)) :=
  propLogic66 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact606 : ¬(CompactSpace (sp3)) :=
  propLogic55 _ _ _ fact605 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact607 : LocallyCompactSpace (sp13) :=
  propLogic65 _ _ _ Shared02.fact508 Shared01.fact638 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact608 : LocallyCompactSpace (sp3) :=
  propLogic63 _ _ _ Shared03.fact499 fact607 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact609 : PrespectralSpace (sp13) :=
  propLogic65 _ _ _ Shared02.fact507 Shared01.fact620 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact610 : PrespectralSpace (sp3) :=
  propLogic63 _ _ _ Shared03.fact496 fact609 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact611 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic66 _ _ _ Shared01.fact614 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact612 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic55 _ _ _ fact611 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact613 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic66 _ _ _ Shared01.fact640 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact614 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic55 _ _ _ fact613 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact615 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic54 _ _ _ Shared02.fact266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact616 : ¬(Finite (sp3)) :=
  propLogic54 _ _ _ Shared02.fact254 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact617 : Countable TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instCountable
private theorem fact618 : Countable (sp13) :=
  propLogic65 _ _ _ fact617 Shared01.fact625 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact619 : Countable (sp3) :=
  propLogic63 _ _ _ Shared03.fact516 fact618 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact620 : FirstCountableTopology (sp13) :=
  propLogic65 _ _ _ Shared02.fact522 Shared01.fact631 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact621 : FirstCountableTopology (sp3) :=
  propLogic63 _ _ _ Shared03.fact508 fact620 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact622 : SecondCountableTopology (sp13) :=
  propLogic65 _ _ _ Shared02.fact521 Shared01.fact643 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact623 : SecondCountableTopology (sp3) :=
  propLogic63 _ _ _ Shared03.fact517 fact622 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact624 : ¬(BaireSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact489 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact625 : T0Space (sp13) :=
  propLogic65 _ _ _ Shared02.fact499 Shared01.fact649 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact626 : T0Space (sp3) :=
  propLogic63 _ _ _ Shared03.fact519 fact625 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact627 : TopologyByExample.TDSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact626 Shared03.fact849 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact628 : T1Space (sp61) :=
  propLogic64 _ _ _ Shared03.fact591 Shared03.fact840 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact629 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact630 : ¬(T2Space (sp61)) :=
  propLogic44 _ _ _ Shared03.fact636 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact631 : TopologyByExample.DSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact592 Shared03.fact841 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact632 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact633 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact594 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact634 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic44 _ _ _ Shared03.fact589 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact635 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact627 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact636 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact596 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact637 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact595 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact638 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact612 Shared03.fact834 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact639 : CompactSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact607 Shared03.fact829 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact640 : LocallyCompactSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact611 Shared03.fact833 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact641 : PrespectralSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact609 Shared03.fact831 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact642 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic41 _ _ _ Shared03.fact827 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact643 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic41 _ _ _ Shared00.fact1024 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact644 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact640 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact645 : ¬(Finite (sp61)) :=
  propLogic44 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact646 : Countable (sp61) :=
  propLogic64 _ _ _ Shared03.fact598 Shared03.fact838 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact647 : FirstCountableTopology (sp61) :=
  propLogic64 _ _ _ Shared03.fact621 Shared01.fact842 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact648 : SecondCountableTopology (sp61) :=
  propLogic64 _ _ _ Shared03.fact620 Shared03.fact836 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact649 : ¬(BaireSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact601 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact650 : T0Space (sp61) :=
  propLogic64 _ _ _ Shared03.fact632 Shared03.fact851 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact651 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic66 _ _ _ Shared02.fact937 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact652 : ¬(T1Space (sp21)) :=
  propLogic67 _ _ _ Shared02.fact677 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact653 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic67 _ _ _ Shared02.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact654 : ¬(T2Space (sp21)) :=
  propLogic67 _ _ _ Shared02.fact679 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact655 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic66 _ _ _ Shared02.fact930 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact656 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic66 _ _ _ Shared02.fact939 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact657 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic66 _ _ _ Shared02.fact936 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact658 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic66 _ _ _ Shared02.fact921 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact659 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic65 _ _ _ Shared01.fact1166 Shared02.fact934 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact660 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic66 _ _ _ Shared02.fact922 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact661 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic66 _ _ _ Shared02.fact924 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact662 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact742 Shared02.fact929 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact663 : CompactSpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact737 Shared02.fact927 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact664 : LocallyCompactSpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact741 Shared02.fact932 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact665 : PrespectralSpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact739 Shared02.fact928 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact666 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic67 _ _ _ Shared03.fact735 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact667 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic67 _ _ _ Shared03.fact755 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact668 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic67 _ _ _ Shared02.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact669 : ¬(Finite (sp21)) :=
  propLogic67 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact670 : Countable (sp51) :=
  propLogic64 _ _ _ Shared03.fact516 fact617 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact671 : Countable (sp21) :=
  propLogic65 _ _ _ Shared03.fact744 fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact672 : FirstCountableTopology (sp21) :=
  propLogic65 _ _ _ Shared03.fact750 Shared02.fact931 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact673 : SecondCountableTopology (sp21) :=
  propLogic65 _ _ _ Shared03.fact758 Shared02.fact935 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact674 : ¬(BaireSpace (sp21)) :=
  propLogic66 _ _ _ Shared02.fact923 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact675 : T0Space (sp21) :=
  propLogic65 _ _ _ Shared03.fact763 Shared02.fact938 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp51)))
private theorem fact676 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic55 _ _ _ Shared02.fact937 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact677 : ¬(T1Space (sp20)) :=
  propLogic54 _ _ _ Shared03.fact92 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact678 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact80 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact679 : ¬(T2Space (sp20)) :=
  propLogic54 _ _ _ Shared03.fact93 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact680 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic55 _ _ _ Shared02.fact930 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact681 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic55 _ _ _ Shared02.fact939 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact682 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic55 _ _ _ Shared02.fact936 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact683 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic55 _ _ _ Shared02.fact921 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact684 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic63 _ _ _ Shared03.fact85 Shared02.fact934 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact685 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic55 _ _ _ Shared02.fact922 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact686 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic55 _ _ _ Shared02.fact924 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact687 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic63 _ _ _ Shared03.fact72 Shared02.fact929 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact688 : ¬(CompactSpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact68 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact689 : LocallyCompactSpace (sp20) :=
  propLogic63 _ _ _ Shared03.fact71 Shared02.fact932 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact690 : PrespectralSpace (sp20) :=
  propLogic63 _ _ _ Shared03.fact69 Shared02.fact928 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact691 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic63 _ _ _ Shared03.fact65 Shared02.fact926 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact692 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact81 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact693 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic54 _ _ _ Shared03.fact79 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact694 : ¬(Finite (sp20)) :=
  propLogic54 _ _ _ Shared03.fact75 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact695 : Countable (sp20) :=
  propLogic63 _ _ _ Shared03.fact73 fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact696 : FirstCountableTopology (sp20) :=
  propLogic63 _ _ _ Shared03.fact76 Shared02.fact931 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact697 : SecondCountableTopology (sp20) :=
  propLogic63 _ _ _ Shared03.fact86 Shared02.fact935 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact698 : ¬(BaireSpace (sp20)) :=
  propLogic55 _ _ _ Shared02.fact923 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact699 : T0Space (sp20) :=
  propLogic63 _ _ _ Shared03.fact89 Shared02.fact938 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp51)))
private theorem fact700 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic79 _ _ fact676 («conditional_rule.open-extension-t-d» (X := (sp20)))
private theorem fact701 : ¬(T1Space (sp8)) :=
  have h1501 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1501
  have _h1500 : Nonempty (sp20) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact702 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have h1505 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1505
  have _h1504 : Nonempty (sp20) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact703 : ¬(T2Space (sp8)) :=
  have h1509 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1509
  have _h1508 : Nonempty (sp20) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact704 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic79 _ _ fact680 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact705 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic79 _ _ fact681 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact706 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic79 _ _ fact682 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact707 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic79 _ _ fact683 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact708 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic69 _ _ fact684 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact709 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic79 _ _ fact685 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact710 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic79 _ _ fact686 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact711 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic69 _ _ fact687 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact712 : CompactSpace (sp8) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact713 : LocallyCompactSpace (sp8) :=
  propLogic69 _ _ fact689 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact714 : PrespectralSpace (sp8) :=
  propLogic69 _ _ fact690 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact715 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic69 _ _ fact691 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact716 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic79 _ _ fact692 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact717 : ¬(ZeroDimensionalSpace (sp8)) :=
  have h1539 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1539
  have _h1538 : Nonempty (sp20) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact718 : ¬(Finite (sp8)) :=
  propLogic79 _ _ fact694 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact719 : Countable (sp8) :=
  propLogic69 _ _ fact695 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact720 : FirstCountableTopology (sp8) :=
  propLogic69 _ _ fact696 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact721 : SecondCountableTopology (sp8) :=
  propLogic69 _ _ fact697 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact722 : ¬(BaireSpace (sp8)) :=
  propLogic79 _ _ fact698 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact723 : T0Space (sp8) :=
  propLogic69 _ _ fact699 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact724 : TopologicalSpace.NoetherianSpace (sp51) :=
  propLogic64 _ _ _ Shared03.fact493 Shared02.fact506 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact725 : ¬(Finite (sp51)) :=
  propLogic44 _ _ _ Shared02.fact254 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact726 : TopologyByExample.TDSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact1028 Shared02.fact586 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact727 : T1Space (sp41) :=
  propLogic63 _ _ _ Shared03.fact1031 Shared02.fact589 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact728 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic55 _ _ _ Shared02.fact576 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact729 : ¬(T2Space (sp41)) :=
  propLogic55 _ _ _ Shared02.fact590 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact730 : TopologyByExample.DSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact1024 Shared02.fact572 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact731 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic55 _ _ _ Shared02.fact591 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact732 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic55 _ _ _ Shared02.fact584 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact733 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic55 _ _ _ Shared02.fact555 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact734 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic55 _ _ _ Shared02.fact579 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact735 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic55 _ _ _ Shared02.fact556 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact736 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic55 _ _ _ Shared02.fact559 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact737 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic63 _ _ _ fact12 Shared02.fact568 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact738 : CompactSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared02.fact562 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact739 : LocallyCompactSpace (sp41) :=
  propLogic63 _ _ _ fact15 Shared02.fact577 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact740 : ¬(PrespectralSpace (sp41)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact741 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic55 _ _ _ Shared02.fact560 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact742 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic55 _ _ _ Shared02.fact578 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact743 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic55 _ _ _ Shared02.fact592 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact744 : ¬(Finite (sp41)) :=
  propLogic55 _ _ _ Shared02.fact573 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact745 : ¬(Countable (sp41)) :=
  propLogic55 _ _ _ Shared02.fact569 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact746 : ¬(FirstCountableTopology (sp41)) :=
  propLogic55 _ _ _ Shared02.fact575 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact747 : ¬(SecondCountableTopology (sp41)) :=
  propLogic55 _ _ _ Shared02.fact581 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact748 : BaireSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact1012 Shared02.fact558 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact749 : T0Space (sp41) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared02.fact588 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact750 : TopologyByExample.TDSpace (sp45) :=
  propLogic26 _ _ _ Shared00.fact990 Shared03.fact694 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact751 : ¬(T1Space (sp45)) :=
  have _h1608 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1609 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact697 («conditional_rule.product-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1612 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1613 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic59 _ _ _ Shared00.fact159 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact753 : ¬(T2Space (sp45)) :=
  have _h1616 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1617 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared00.fact166 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact754 : TopologyByExample.DSpace (sp45) :=
  propLogic26 _ _ _ Shared00.fact1008 Shared03.fact675 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact755 : TopologyByExample.SoberSpace (sp45) :=
  propLogic26 _ _ _ Shared00.fact1011 Shared03.fact676 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact756 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic4 _ _ fact755 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp45)))
private theorem fact757 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h1626 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1627 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared00.fact986 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h1630 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1631 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic60 _ _ _ _ _ Shared00.fact1009 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h1634 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1635 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared00.fact992 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h1638 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1639 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared00.fact991 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic26 _ _ _ Shared00.fact1004 Shared03.fact685 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact762 : ¬(CompactSpace (sp45)) :=
  have _h1644 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1645 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared00.fact997 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact763 : LocallyCompactSpace (sp45) :=
  propLogic26 _ _ _ Shared00.fact1002 Shared03.fact672 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact764 : PrespectralSpace (sp45) :=
  propLogic26 _ _ _ Shared00.fact1003 Shared03.fact683 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact765 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h1652 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1653 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact679 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact766 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h1656 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1657 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact521 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1660 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1661 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared00.fact169 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact768 : ¬(Finite (sp45)) :=
  have _h1664 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1665 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared00.fact157 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact769 : ¬(Countable (sp45)) :=
  have _h1668 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1669 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared00.fact1007 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact770 : ¬(FirstCountableTopology (sp45)) :=
  have _h1672 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic31 _ _ Shared00.fact985 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact771 : ¬(SecondCountableTopology (sp45)) :=
  have _h1675 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic31 _ _ Shared00.fact1010 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact772 : BaireSpace (sp45) :=
  have _h1678 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h1679 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic57 _ _ _ _ _ _ _ Shared00.fact994 Shared03.fact672 Shared03.fact677 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact773 : T0Space (sp45) :=
  propLogic26 _ _ _ Shared00.fact1012 Shared03.fact693 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact774 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic55 _ _ _ Shared00.fact466 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact775 : ¬(T1Space (sp32)) :=
  propLogic55 _ _ _ Shared00.fact469 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact776 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic55 _ _ _ Shared00.fact460 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact777 : ¬(T2Space (sp32)) :=
  propLogic55 _ _ _ Shared00.fact470 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact778 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic55 _ _ _ Shared00.fact457 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact779 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic55 _ _ _ Shared00.fact471 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact780 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic55 _ _ _ Shared00.fact464 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact781 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic55 _ _ _ Shared00.fact438 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact782 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic55 _ _ _ Shared00.fact462 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact783 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic55 _ _ _ Shared00.fact441 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact784 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic55 _ _ _ Shared00.fact448 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact785 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic63 _ _ _ fact12 Shared00.fact455 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact786 : CompactSpace (sp32) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared00.fact452 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact787 : LocallyCompactSpace (sp32) :=
  propLogic63 _ _ _ fact15 Shared00.fact461 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact788 : ¬(PrespectralSpace (sp32)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact789 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic63 _ _ _ Shared03.fact1015 Shared00.fact450 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact790 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic54 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact791 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic55 _ _ _ Shared00.fact472 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact792 : ¬(Finite (sp32)) :=
  propLogic55 _ _ _ Shared00.fact458 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact793 : ¬(Countable (sp32)) :=
  propLogic55 _ _ _ Shared00.fact456 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact794 : ¬(FirstCountableTopology (sp32)) :=
  propLogic55 _ _ _ Shared00.fact459 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact795 : ¬(SecondCountableTopology (sp32)) :=
  propLogic55 _ _ _ Shared00.fact463 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact796 : BaireSpace (sp32) :=
  propLogic63 _ _ _ Shared03.fact1012 Shared00.fact447 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact797 : T0Space (sp32) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared00.fact468 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact798 : TopologyByExample.TDSpace (sp23) :=
  propLogic69 _ _ fact34 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact799 : ¬(T1Space (sp23)) :=
  have h1736 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1736
  have h1737 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1737
  have h1735 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1735
  have _h1734 : Nonempty (sp48) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact800 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have h1742 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1742
  have h1743 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1743
  have h1741 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1741
  have _h1740 : Nonempty (sp48) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact801 : ¬(T2Space (sp23)) :=
  have h1748 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1748
  have h1749 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1749
  have h1747 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1747
  have _h1746 : Nonempty (sp48) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact802 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic79 _ _ fact38 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact803 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic79 _ _ fact39 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact804 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic79 _ _ fact40 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact805 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic93 _ _ fact41 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact806 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic94 _ _ _ fact42 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact807 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic79 _ _ fact43 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact808 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic79 _ _ fact44 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact809 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic69 _ _ fact45 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact810 : CompactSpace (sp23) :=
  propLogic69 _ _ fact46 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact811 : LocallyCompactSpace (sp23) :=
  propLogic69 _ _ fact47 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact812 : ¬(PrespectralSpace (sp23)) :=
  propLogic79 _ _ fact48 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact813 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic69 _ _ fact49 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact814 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic79 _ _ fact50 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact815 : ¬(ZeroDimensionalSpace (sp23)) :=
  have h1780 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1780
  have h1781 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1781
  have h1779 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1779
  have _h1778 : Nonempty (sp48) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact816 : ¬(Finite (sp23)) :=
  propLogic79 _ _ fact52 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact817 : ¬(Countable (sp23)) :=
  propLogic79 _ _ fact53 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact818 : ¬(FirstCountableTopology (sp23)) :=
  propLogic79 _ _ fact54 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact819 : ¬(SecondCountableTopology (sp23)) :=
  propLogic79 _ _ fact55 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact820 : BaireSpace (sp23) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact821 : T0Space (sp23) :=
  propLogic69 _ _ fact57 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact822 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic55 _ _ _ Shared01.fact600 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact823 : ¬(T1Space (sp49)) :=
  propLogic55 _ _ _ Shared01.fact603 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact824 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic55 _ _ _ Shared01.fact594 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact825 : ¬(T2Space (sp49)) :=
  propLogic55 _ _ _ Shared01.fact604 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact826 : TopologyByExample.DSpace (sp49) :=
  propLogic63 _ _ _ Shared03.fact1024 Shared01.fact591 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact827 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic55 _ _ _ Shared01.fact605 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact828 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic55 _ _ _ Shared01.fact598 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact829 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic55 _ _ _ Shared01.fact572 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact830 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic55 _ _ _ Shared01.fact596 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact831 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic55 _ _ _ Shared01.fact573 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact832 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic55 _ _ _ Shared01.fact580 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact833 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic63 _ _ _ fact12 Shared01.fact587 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact834 : CompactSpace (sp49) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared01.fact584 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact835 : LocallyCompactSpace (sp49) :=
  propLogic63 _ _ _ fact15 Shared01.fact595 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact836 : ¬(PrespectralSpace (sp49)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact837 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic63 _ _ _ Shared03.fact1015 Shared01.fact582 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact838 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic54 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact839 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic55 _ _ _ Shared01.fact606 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact840 : ¬(Finite (sp49)) :=
  propLogic55 _ _ _ Shared01.fact592 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact841 : ¬(Countable (sp49)) :=
  propLogic55 _ _ _ Shared01.fact588 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact842 : ¬(FirstCountableTopology (sp49)) :=
  propLogic55 _ _ _ Shared01.fact593 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact843 : ¬(SecondCountableTopology (sp49)) :=
  propLogic55 _ _ _ Shared01.fact597 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact844 : BaireSpace (sp49) :=
  propLogic63 _ _ _ Shared03.fact1012 Shared01.fact579 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact845 : T0Space (sp49) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared01.fact601 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact846 : TopologyByExample.TDSpace (sp66) :=
  propLogic64 _ _ _ Shared03.fact1028 Shared03.fact312 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact847 : T1Space (sp66) :=
  propLogic64 _ _ _ Shared03.fact1031 Shared03.fact283 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact848 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact656 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact849 : ¬(T2Space (sp66)) :=
  propLogic41 _ _ _ Shared03.fact665 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact850 : TopologyByExample.DSpace (sp66) :=
  propLogic64 _ _ _ Shared03.fact1024 Shared03.fact284 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact851 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact285 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact852 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact286 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact853 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic41 _ _ _ Shared03.fact281 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact854 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact313 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact855 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact288 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact856 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact287 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact857 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic64 _ _ _ fact12 Shared03.fact299 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact858 : CompactSpace (sp66) :=
  propLogic64 _ _ _ Shared03.fact1016 Shared03.fact648 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact859 : LocallyCompactSpace (sp66) :=
  propLogic64 _ _ _ fact15 Shared03.fact298 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact860 : ¬(PrespectralSpace (sp66)) :=
  propLogic44 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact861 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic64 _ _ _ Shared03.fact1015 Shared03.fact294 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact862 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic44 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact863 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact669 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact864 : ¬(Finite (sp66)) :=
  propLogic41 _ _ _ Shared03.fact307 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact865 : ¬(Countable (sp66)) :=
  propLogic41 _ _ _ Shared03.fact303 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact866 : ¬(FirstCountableTopology (sp66)) :=
  propLogic41 _ _ _ Shared03.fact280 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact867 : ¬(SecondCountableTopology (sp66)) :=
  propLogic41 _ _ _ Shared03.fact306 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact868 : BaireSpace (sp66) :=
  propLogic64 _ _ _ Shared03.fact1012 Shared03.fact290 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact869 : T0Space (sp66) :=
  propLogic64 _ _ _ Shared03.fact1030 Shared03.fact318 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact870 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic41 _ _ _ Shared02.fact752 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact871 : ¬(T1Space (sp64)) :=
  propLogic41 _ _ _ Shared02.fact755 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact872 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic41 _ _ _ Shared02.fact748 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact873 : ¬(T2Space (sp64)) :=
  propLogic41 _ _ _ Shared02.fact757 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact874 : TopologyByExample.DSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact1024 Shared02.fact745 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact875 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact1032 Shared02.fact739 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact876 : TopologyByExample.SoberSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact1026 Shared02.fact738 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact877 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic41 _ _ _ Shared01.fact892 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact878 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact900 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact879 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact894 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact880 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact893 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact881 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic64 _ _ _ fact12 Shared01.fact586 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact882 : CompactSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact1016 Shared01.fact583 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact883 : LocallyCompactSpace (sp64) :=
  propLogic64 _ _ _ fact15 Shared02.fact737 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact884 : ¬(PrespectralSpace (sp64)) :=
  propLogic44 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact885 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact1015 Shared01.fact896 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic44 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact887 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic41 _ _ _ Shared01.fact904 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact888 : ¬(Finite (sp64)) :=
  propLogic41 _ _ _ Shared02.fact747 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact889 : ¬(Countable (sp64)) :=
  propLogic41 _ _ _ Shared02.fact742 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact890 : ¬(FirstCountableTopology (sp64)) :=
  propLogic41 _ _ _ Shared01.fact891 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact891 : ¬(SecondCountableTopology (sp64)) :=
  propLogic41 _ _ _ Shared01.fact901 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact892 : BaireSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact1012 Shared01.fact895 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact893 : T0Space (sp64) :=
  propLogic64 _ _ _ Shared03.fact1030 Shared02.fact744 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact894 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic79 _ _ fact106 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact895 : ¬(T1Space (sp6)) :=
  have h1943 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1943
  have _h1942 : Nonempty (sp22) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp22)))
private theorem fact896 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have h1947 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1947
  have _h1946 : Nonempty (sp22) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp22)))
private theorem fact897 : ¬(T2Space (sp6)) :=
  have h1951 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1951
  have _h1950 : Nonempty (sp22) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp22)))
private theorem fact898 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic79 _ _ fact110 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact899 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic79 _ _ fact111 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact900 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic79 _ _ fact112 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact901 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic93 _ _ fact113 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact902 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic94 _ _ _ fact114 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact903 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic79 _ _ fact115 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact904 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic79 _ _ fact116 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact905 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic79 _ _ fact117 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact906 : ¬(CompactSpace (sp6)) :=
  propLogic79 _ _ fact118 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact907 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic79 _ _ fact119 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact908 : ¬(PrespectralSpace (sp6)) :=
  propLogic79 _ _ fact120 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact909 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic79 _ _ fact121 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact910 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic79 _ _ fact122 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact911 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h1981 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1981
  have _h1980 : Nonempty (sp22) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact912 : ¬(Finite (sp6)) :=
  propLogic79 _ _ fact124 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact913 : Countable (sp6) :=
  propLogic69 _ _ fact125 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact914 : ¬(FirstCountableTopology (sp6)) :=
  propLogic79 _ _ fact126 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact915 : ¬(SecondCountableTopology (sp6)) :=
  propLogic79 _ _ fact127 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact916 : BaireSpace (sp6) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact917 : T0Space (sp6) :=
  propLogic69 _ _ fact129 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact918 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic79 _ _ fact130 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact919 : ¬(T1Space (sp26)) :=
  have h1999 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h1999
  have h2000 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2000
  have _h1998 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact920 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have h2004 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h2004
  have h2005 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2005
  have _h2003 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact921 : ¬(T2Space (sp26)) :=
  have h2009 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h2009
  have h2010 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2010
  have _h2008 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact922 : TopologyByExample.DSpace (sp26) :=
  propLogic69 _ _ fact134 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact923 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic79 _ _ fact135 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact924 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic79 _ _ fact136 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact925 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic93 _ _ fact137 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact926 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic94 _ _ _ fact138 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact927 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic79 _ _ fact139 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact928 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic79 _ _ fact140 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact929 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic79 _ _ fact141 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact930 : ¬(CompactSpace (sp26)) :=
  propLogic79 _ _ fact142 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact931 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic79 _ _ fact143 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact932 : ¬(PrespectralSpace (sp26)) :=
  propLogic79 _ _ fact144 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact933 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic79 _ _ fact145 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact934 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic79 _ _ fact146 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact935 : ¬(ZeroDimensionalSpace (sp26)) :=
  have h2040 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h2040
  have h2041 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2041
  have _h2039 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact936 : ¬(Finite (sp26)) :=
  propLogic79 _ _ fact148 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact937 : Countable (sp26) :=
  propLogic69 _ _ fact149 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact938 : ¬(FirstCountableTopology (sp26)) :=
  propLogic79 _ _ fact150 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact939 : ¬(SecondCountableTopology (sp26)) :=
  propLogic79 _ _ fact151 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact940 : BaireSpace (sp26) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact941 : T0Space (sp26) :=
  propLogic69 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact942 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic38 _ _ fact180 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact943 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic38 _ _ fact184 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact944 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact943 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact945 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic38 _ _ fact195 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact946 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact945 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact947 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact948 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have h2071 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2071
  have _h2070 : Nonempty (sp22) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp22)))
private theorem fact949 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic31 _ _ fact948 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact950 : ¬(T2Space (sp0)) :=
  propLogic21 _ _ _ fact947 fact949 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact951 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic38 _ _ fact185 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact952 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic38 _ _ fact186 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact953 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic31 _ _ fact187 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact954 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic95 _ _ _ fact188 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact955 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic38 _ _ fact189 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact956 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic38 _ _ fact190 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact957 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic38 _ _ fact191 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact958 : CompactSpace (sp0) :=
  propLogic27 _ _ fact192 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact959 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic38 _ _ fact193 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact960 : ¬(PrespectralSpace (sp0)) :=
  propLogic38 _ _ fact194 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact961 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic38 _ _ fact196 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact962 : LocallyPathConnectedSpace (sp0) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp9)))
private theorem fact963 : LocallyConnectedSpace (sp0) :=
  propLogic3 _ _ fact962 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact964 : CountablyCompactSpace (sp9) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp22)))
private theorem fact965 : CountablyCompactSpace (sp0) :=
  propLogic27 _ _ fact964 («conditional_rule.closed-extension-countably-compact» (X := (sp9)))
private theorem fact966 : ¬(FirstCountableTopology (sp0)) :=
  propLogic38 _ _ fact200 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact967 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic24 _ _ _ fact965 fact966 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact968 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic24 _ _ _ fact963 fact967 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact969 : ¬(Finite (sp0)) :=
  propLogic38 _ _ fact198 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact970 : Countable (sp0) :=
  propLogic27 _ _ fact199 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact971 : ¬(SecondCountableTopology (sp0)) :=
  propLogic38 _ _ fact201 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact972 : BaireSpace (sp0) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact973 : T0Space (sp0) :=
  propLogic27 _ _ fact203 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact974 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic38 _ _ fact204 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact975 : ¬(T1Space (sp10)) :=
  propLogic1 _ _ fact974 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp10)))
private theorem fact976 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic38 _ _ fact219 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact977 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact978 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp30)))
private theorem fact979 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp30)) :=
  have h2135 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h2135
  have h2136 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2136
  have _h2134 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp53)))
private theorem fact980 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic31 _ _ fact979 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp30)))
private theorem fact981 : ¬(T2Space (sp10)) :=
  propLogic21 _ _ _ fact978 fact980 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact982 : TopologyByExample.DSpace (sp10) :=
  propLogic27 _ _ fact208 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact983 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic38 _ _ fact209 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact984 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic38 _ _ fact210 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact985 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic31 _ _ fact211 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact986 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic95 _ _ _ fact212 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact987 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic38 _ _ fact213 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact988 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic38 _ _ fact214 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact989 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic38 _ _ fact215 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact990 : CompactSpace (sp10) :=
  propLogic27 _ _ fact216 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact991 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic38 _ _ fact217 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact992 : ¬(PrespectralSpace (sp10)) :=
  propLogic38 _ _ fact218 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact993 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic38 _ _ fact220 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact994 : LocallyPathConnectedSpace (sp10) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp30)))
private theorem fact995 : LocallyConnectedSpace (sp10) :=
  propLogic3 _ _ fact994 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp10)))
private theorem fact996 : CountablyCompactSpace (sp30) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp53)))
private theorem fact997 : CountablyCompactSpace (sp10) :=
  propLogic27 _ _ fact996 («conditional_rule.closed-extension-countably-compact» (X := (sp30)))
private theorem fact998 : ¬(FirstCountableTopology (sp10)) :=
  propLogic38 _ _ fact224 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact999 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic24 _ _ _ fact997 fact998 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp10)))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic24 _ _ _ fact995 fact999 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp10)))
private theorem fact1001 : ¬(Finite (sp10)) :=
  propLogic38 _ _ fact222 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1002 : Countable (sp10) :=
  propLogic27 _ _ fact223 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1003 : ¬(SecondCountableTopology (sp10)) :=
  propLogic38 _ _ fact225 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1004 : BaireSpace (sp10) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1005 : T0Space (sp10) :=
  propLogic27 _ _ fact227 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1006 : TopologyByExample.TDSpace (sp19) :=
  propLogic63 _ _ _ Shared03.fact1028 Shared00.fact379 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1007 : ¬(T1Space (sp19)) :=
  propLogic55 _ _ _ Shared00.fact383 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1008 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic55 _ _ _ Shared00.fact364 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1009 : ¬(T2Space (sp19)) :=
  propLogic55 _ _ _ Shared00.fact385 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1010 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic55 _ _ _ Shared00.fact356 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1011 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic55 _ _ _ Shared00.fact386 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1012 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic55 _ _ _ Shared00.fact376 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1013 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic55 _ _ _ Shared00.fact329 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1014 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic55 _ _ _ Shared00.fact369 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1015 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic55 _ _ _ Shared00.fact332 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1016 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic55 _ _ _ Shared00.fact339 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1017 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic63 _ _ _ fact12 Shared00.fact352 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1018 : CompactSpace (sp19) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared00.fact344 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1019 : LocallyCompactSpace (sp19) :=
  propLogic63 _ _ _ fact15 Shared00.fact365 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1020 : ¬(PrespectralSpace (sp19)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1021 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic55 _ _ _ Shared00.fact341 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1022 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic55 _ _ _ Shared00.fact367 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1023 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic55 _ _ _ Shared00.fact387 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1024 : ¬(Finite (sp19)) :=
  propLogic55 _ _ _ Shared00.fact358 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1025 : ¬(Countable (sp19)) :=
  propLogic55 _ _ _ Shared00.fact354 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1026 : FirstCountableTopology (sp19) :=
  propLogic63 _ _ _ fact341 Shared00.fact362 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1027 : ¬(SecondCountableTopology (sp19)) :=
  propLogic55 _ _ _ Shared00.fact372 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1028 : BaireSpace (sp19) :=
  propLogic63 _ _ _ Shared03.fact1012 Shared00.fact338 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1029 : T0Space (sp19) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared00.fact381 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1030 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic67 _ _ _ Shared02.fact500 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1031 : ¬(T1Space (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1056 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1032 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1041 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1033 : ¬(T2Space (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1057 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1034 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1036 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1035 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1058 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1036 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1053 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1037 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic67 _ _ _ Shared02.fact501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1038 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact933 Shared01.fact1050 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1039 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic67 _ _ _ Shared02.fact504 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1040 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic67 _ _ _ Shared02.fact503 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1041 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact518 Shared01.fact1033 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1042 : ¬(CompactSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1028 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1043 : LocallyCompactSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact508 Shared01.fact1043 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1044 : PrespectralSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact507 Shared01.fact1031 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1045 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1026 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1046 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1045 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1047 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1059 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1048 : ¬(Finite (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1037 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1049 : ¬(Countable (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1035 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1050 : FirstCountableTopology (sp5) :=
  propLogic65 _ _ _ Shared02.fact522 Shared01.fact1040 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1051 : ¬(SecondCountableTopology (sp5)) :=
  propLogic66 _ _ _ Shared01.fact1052 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1052 : BaireSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact942 Shared01.fact1024 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1053 : T0Space (sp5) :=
  propLogic65 _ _ _ Shared02.fact499 Shared01.fact1055 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1054 : ¬(T1Space (sp33)) :=
  propLogic66 _ _ _ Shared02.fact678 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1055 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic66 _ _ _ Shared02.fact662 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1056 : ¬(T2Space (sp33)) :=
  propLogic66 _ _ _ Shared02.fact680 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1057 : TopologyByExample.DSpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact997 Shared02.fact657 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1058 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact510 Shared02.fact681 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1059 : TopologyByExample.SoberSpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact509 Shared02.fact668 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1060 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic66 _ _ _ Shared02.fact685 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1061 : ¬(Finite (sp33)) :=
  propLogic66 _ _ _ Shared02.fact658 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1062 : BaireSpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact942 Shared02.fact644 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1063 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic55 _ _ _ Shared02.fact493 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1064 : ¬(T1Space (sp29)) :=
  propLogic55 _ _ _ Shared02.fact495 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1065 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic55 _ _ _ Shared02.fact488 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1066 : ¬(T2Space (sp29)) :=
  propLogic55 _ _ _ Shared02.fact496 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1067 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic55 _ _ _ Shared02.fact482 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1068 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic55 _ _ _ Shared02.fact497 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1069 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic55 _ _ _ Shared02.fact492 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1070 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic55 _ _ _ Shared02.fact462 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1071 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic55 _ _ _ Shared02.fact490 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1072 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic54 _ _ _ fact327 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1073 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic54 _ _ _ fact330 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1074 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic63 _ _ _ fact12 Shared02.fact480 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1075 : CompactSpace (sp29) :=
  propLogic63 _ _ _ Shared03.fact1016 Shared02.fact476 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1076 : LocallyCompactSpace (sp29) :=
  propLogic63 _ _ _ fact15 Shared02.fact489 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1077 : ¬(PrespectralSpace (sp29)) :=
  propLogic54 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1078 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic63 _ _ _ Shared03.fact1015 Shared02.fact474 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1079 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic54 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1080 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic55 _ _ _ Shared02.fact498 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1081 : ¬(Finite (sp29)) :=
  propLogic55 _ _ _ Shared02.fact483 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1082 : ¬(Countable (sp29)) :=
  propLogic55 _ _ _ Shared02.fact481 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1083 : FirstCountableTopology (sp29) :=
  propLogic63 _ _ _ fact341 Shared02.fact487 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1084 : ¬(SecondCountableTopology (sp29)) :=
  propLogic55 _ _ _ Shared02.fact491 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1085 : BaireSpace (sp29) :=
  propLogic63 _ _ _ Shared03.fact1012 Shared02.fact470 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1086 : T0Space (sp29) :=
  propLogic63 _ _ _ Shared03.fact1030 Shared02.fact494 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1087 : TopologyByExample.TDSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact1028 Shared03.fact571 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1088 : ¬(T1Space (sp56)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1089 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact563 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1090 : ¬(T2Space (sp56)) :=
  propLogic41 _ _ _ Shared03.fact576 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1091 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact554 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1092 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact562 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1093 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact569 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1094 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic44 _ _ _ fact323 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1095 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact557 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1096 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic44 _ _ _ fact327 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1097 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic44 _ _ _ fact330 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1098 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic64 _ _ _ fact12 Shared03.fact549 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1099 : CompactSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact1016 Shared03.fact544 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1100 : LocallyCompactSpace (sp56) :=
  propLogic64 _ _ _ fact15 Shared03.fact548 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1101 : ¬(PrespectralSpace (sp56)) :=
  propLogic44 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1102 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact1015 Shared02.fact43 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1103 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic44 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact584 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1105 : ¬(Finite (sp56)) :=
  propLogic41 _ _ _ Shared03.fact558 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1106 : ¬(Countable (sp56)) :=
  propLogic41 _ _ _ Shared03.fact552 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1107 : FirstCountableTopology (sp56) :=
  propLogic64 _ _ _ fact341 Shared03.fact560 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1108 : ¬(SecondCountableTopology (sp56)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1109 : BaireSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact1012 Shared02.fact40 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1110 : T0Space (sp56) :=
  propLogic64 _ _ _ Shared03.fact1030 Shared03.fact556 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1111 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic66 _ _ _ Shared02.fact975 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1112 : ¬(T1Space (sp25)) :=
  propLogic66 _ _ _ Shared02.fact978 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1113 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic66 _ _ _ Shared02.fact964 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1114 : ¬(T2Space (sp25)) :=
  propLogic66 _ _ _ Shared02.fact980 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1115 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic66 _ _ _ Shared02.fact958 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1116 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic66 _ _ _ Shared02.fact981 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1117 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic66 _ _ _ Shared02.fact974 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1118 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic66 _ _ _ Shared02.fact940 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1119 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact897 Shared02.fact967 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1120 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic66 _ _ _ Shared02.fact941 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1121 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic66 _ _ _ Shared02.fact945 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1122 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact883 Shared02.fact956 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1123 : ¬(CompactSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact877 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1124 : LocallyCompactSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact882 Shared02.fact965 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1125 : PrespectralSpace (sp25) :=
  propLogic65 _ _ _ Shared02.fact106 Shared02.fact952 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1126 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact873 Shared02.fact948 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1127 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact893 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1128 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic66 _ _ _ Shared02.fact984 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1129 : ¬(Finite (sp25)) :=
  propLogic67 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1130 : ¬(Countable (sp25)) :=
  propLogic67 _ _ _ Shared03.fact885 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1131 : FirstCountableTopology (sp25) :=
  propLogic65 _ _ _ Shared02.fact114 Shared02.fact962 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1132 : ¬(SecondCountableTopology (sp25)) :=
  propLogic67 _ _ _ Shared03.fact901 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1133 : BaireSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact861 Shared02.fact944 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1134 : T0Space (sp25) :=
  propLogic65 _ _ _ Shared03.fact904 Shared02.fact976 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp43)))
private theorem fact1135 : TopologyByExample.DSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact896 Shared02.fact997 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1136 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic63 _ _ _ Shared02.fact122 Shared02.fact510 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1137 : TopologyByExample.SoberSpace (sp57) :=
  propLogic63 _ _ _ Shared02.fact119 Shared02.fact509 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1138 : PrespectralSpace (sp57) :=
  propLogic63 _ _ _ Shared02.fact106 Shared02.fact507 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1139 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact873 Shared02.fact925 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1140 : ¬(T1Space (sp35)) :=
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
  propLogic44 _ _ _ Shared03.fact574 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1141 : ¬(TopologyByExample.KCSpace (sp35)) :=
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
  propLogic48 _ _ _ Shared03.fact563 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1142 : ¬(T2Space (sp35)) :=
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
  propLogic44 _ _ _ Shared03.fact576 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1143 : ¬(ZeroDimensionalSpace (sp35)) :=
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
  propLogic44 _ _ _ Shared03.fact584 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1144 : ¬(Finite (sp35)) :=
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
  propLogic44 _ _ _ Shared03.fact558 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1145 : ¬(Countable (sp35)) :=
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
  propLogic44 _ _ _ Shared03.fact552 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1146 : ¬(SecondCountableTopology (sp35)) :=
  have _h2493 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic31 _ _ Shared03.fact567 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1147 : TopologyByExample.TDSpace (sp16) :=
  propLogic69 _ _ fact433 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1148 : ¬(T1Space (sp16)) :=
  have h2500 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2500
  have h2501 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2501
  have h2499 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2499
  have _h2498 : Nonempty (sp40) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1149 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have h2506 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2506
  have h2507 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2507
  have h2505 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2505
  have _h2504 : Nonempty (sp40) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1150 : ¬(T2Space (sp16)) :=
  have h2512 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2512
  have h2513 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2513
  have h2511 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2511
  have _h2510 : Nonempty (sp40) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1151 : TopologyByExample.DSpace (sp16) :=
  propLogic69 _ _ fact437 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1152 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic79 _ _ fact438 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1153 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic79 _ _ fact439 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1154 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic93 _ _ fact440 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1155 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic94 _ _ _ fact441 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1156 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic79 _ _ fact442 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1157 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic79 _ _ fact443 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1158 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic69 _ _ fact444 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1159 : CompactSpace (sp16) :=
  propLogic69 _ _ fact445 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1160 : LocallyCompactSpace (sp16) :=
  propLogic69 _ _ fact446 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1161 : ¬(PrespectralSpace (sp16)) :=
  propLogic79 _ _ fact447 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1162 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic79 _ _ fact448 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1163 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic79 _ _ fact449 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp16)) :=
  have h2544 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2544
  have h2545 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2545
  have h2543 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2543
  have _h2542 : Nonempty (sp40) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1165 : ¬(Finite (sp16)) :=
  propLogic79 _ _ fact451 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1166 : ¬(Countable (sp16)) :=
  propLogic79 _ _ fact452 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1167 : FirstCountableTopology (sp16) :=
  propLogic69 _ _ fact453 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1168 : SecondCountableTopology (sp16) :=
  propLogic69 _ _ fact454 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1169 : BaireSpace (sp16) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1170 : T0Space (sp16) :=
  propLogic69 _ _ fact456 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1171 : TopologyByExample.TDSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact1028 Shared03.fact718 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1172 : ¬(T1Space (sp60)) :=
  propLogic41 _ _ _ Shared03.fact721 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1173 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact987 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1174 : ¬(T2Space (sp60)) :=
  propLogic41 _ _ _ Shared03.fact996 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1175 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact705 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1176 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact715 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1177 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact716 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1178 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic44 _ _ _ fact323 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1179 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic44 _ _ _ fact498 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1180 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic44 _ _ _ fact327 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1181 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic44 _ _ _ fact330 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1182 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic64 _ _ _ fact12 Shared03.fact982 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1183 : CompactSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact1016 Shared03.fact977 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1184 : LocallyCompactSpace (sp60) :=
  propLogic64 _ _ _ fact15 Shared03.fact981 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1185 : ¬(PrespectralSpace (sp60)) :=
  propLogic44 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1186 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact1015 Shared03.fact975 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1187 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic44 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1188 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact1000 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1189 : ¬(Finite (sp60)) :=
  propLogic41 _ _ _ Shared03.fact986 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1190 : ¬(Countable (sp60)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1191 : FirstCountableTopology (sp60) :=
  propLogic64 _ _ _ fact341 Shared03.fact708 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1192 : SecondCountableTopology (sp60) :=
  propLogic64 _ _ _ fact429 Shared03.fact712 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1193 : BaireSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact1012 Shared03.fact702 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1194 : T0Space (sp60) :=
  propLogic64 _ _ _ Shared03.fact1030 Shared03.fact714 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1195 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic79 _ _ fact515 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1196 : ¬(T1Space (sp18)) :=
  have h2612 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2612
  have h2613 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2613
  have h2611 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2611
  have _h2610 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1197 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h2618 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2618
  have h2619 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2619
  have h2617 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2617
  have _h2616 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1198 : ¬(T2Space (sp18)) :=
  have h2624 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2624
  have h2625 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2625
  have h2623 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2623
  have _h2622 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1199 : TopologyByExample.DSpace (sp18) :=
  propLogic69 _ _ fact519 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1200 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic79 _ _ fact520 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1201 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic79 _ _ fact521 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1202 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic93 _ _ fact522 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1203 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic94 _ _ _ fact523 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1204 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic79 _ _ fact524 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1205 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic79 _ _ fact525 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1206 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic69 _ _ fact526 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1207 : CompactSpace (sp18) :=
  propLogic69 _ _ fact527 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1208 : LocallyCompactSpace (sp18) :=
  propLogic69 _ _ fact528 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1209 : ¬(PrespectralSpace (sp18)) :=
  propLogic79 _ _ fact529 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1210 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic69 _ _ fact530 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1211 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic79 _ _ fact531 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h2656 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2656
  have h2657 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2657
  have h2655 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2655
  have _h2654 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1213 : ¬(Finite (sp18)) :=
  propLogic79 _ _ fact533 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1214 : ¬(Countable (sp18)) :=
  propLogic79 _ _ fact534 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1215 : FirstCountableTopology (sp18) :=
  propLogic69 _ _ fact535 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1216 : SecondCountableTopology (sp18) :=
  propLogic69 _ _ fact536 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1217 : BaireSpace (sp18) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1218 : T0Space (sp18) :=
  propLogic69 _ _ fact538 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1219 : TopologyByExample.TDSpace (sp54) :=
  propLogic69 _ _ fact539 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1220 : ¬(T1Space (sp54)) :=
  have h2676 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2676
  have h2677 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2677
  have h2675 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2675
  have _h2674 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1221 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have h2682 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2682
  have h2683 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2683
  have h2681 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2681
  have _h2680 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1222 : ¬(T2Space (sp54)) :=
  have h2688 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2688
  have h2689 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2689
  have h2687 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2687
  have _h2686 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1223 : TopologyByExample.DSpace (sp54) :=
  propLogic69 _ _ fact543 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1224 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic79 _ _ fact544 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1225 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic79 _ _ fact545 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1226 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic93 _ _ fact546 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1227 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic94 _ _ _ fact547 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1228 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic79 _ _ fact548 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1229 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic79 _ _ fact549 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1230 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic69 _ _ fact550 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1231 : CompactSpace (sp54) :=
  propLogic69 _ _ fact551 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1232 : LocallyCompactSpace (sp54) :=
  propLogic69 _ _ fact552 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1233 : ¬(PrespectralSpace (sp54)) :=
  propLogic79 _ _ fact553 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1234 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic69 _ _ fact554 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1235 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic79 _ _ fact555 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1236 : ¬(ZeroDimensionalSpace (sp54)) :=
  have h2720 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2720
  have h2721 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h2721
  have h2719 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h2719
  have _h2718 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1237 : ¬(Finite (sp54)) :=
  propLogic79 _ _ fact557 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1238 : ¬(Countable (sp54)) :=
  propLogic79 _ _ fact558 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1239 : FirstCountableTopology (sp54) :=
  propLogic69 _ _ fact559 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1240 : SecondCountableTopology (sp54) :=
  propLogic69 _ _ fact560 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1241 : BaireSpace (sp54) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1242 : T0Space (sp54) :=
  propLogic69 _ _ fact562 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1243 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic41 _ _ _ Shared03.fact384 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1244 : ¬(T1Space (sp62)) :=
  propLogic41 _ _ _ Shared03.fact634 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1245 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic41 _ _ _ Shared03.fact752 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1246 : ¬(T2Space (sp62)) :=
  propLogic41 _ _ _ Shared03.fact766 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1247 : TopologyByExample.DSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact1024 Shared03.fact356 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1248 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact1032 Shared03.fact394 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1249 : TopologyByExample.SoberSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact1026 Shared03.fact393 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic41 _ _ _ Shared03.fact725 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1251 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic44 _ _ _ fact498 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1252 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic44 _ _ _ fact327 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1253 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic44 _ _ _ fact330 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1254 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic64 _ _ _ fact12 Shared03.fact472 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1255 : CompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact1016 Shared03.fact468 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1256 : LocallyCompactSpace (sp62) :=
  propLogic64 _ _ _ fact15 Shared03.fact463 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1257 : ¬(PrespectralSpace (sp62)) :=
  propLogic44 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1258 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact1015 Shared03.fact338 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1259 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic44 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1260 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic41 _ _ _ Shared03.fact770 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1261 : ¬(Finite (sp62)) :=
  propLogic41 _ _ _ Shared03.fact748 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1262 : ¬(Countable (sp62)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1263 : FirstCountableTopology (sp62) :=
  propLogic64 _ _ _ fact341 Shared03.fact478 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1264 : SecondCountableTopology (sp62) :=
  propLogic64 _ _ _ fact429 Shared03.fact477 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1265 : BaireSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact1012 Shared00.fact131 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1266 : T0Space (sp62) :=
  propLogic64 _ _ _ Shared03.fact1030 Shared03.fact387 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1267 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h2784 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h2785 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic88 _ _ fact18 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact1268 : ¬(Finite (Circle × Circle)) :=
  have _h2788 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h2789 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic88 _ _ Shared03.fact1017 («conditional_rule.product-finite» (X := (Circle)) (Y := (Circle)))
private theorem fact1269 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic55 _ _ _ Shared01.fact852 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : ¬(T1Space (sp24)) :=
  propLogic54 _ _ _ Shared03.fact92 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic54 _ _ _ Shared03.fact80 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(T2Space (sp24)) :=
  propLogic54 _ _ _ Shared03.fact93 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : TopologyByExample.DSpace (sp24) :=
  propLogic63 _ _ _ Shared03.fact74 Shared01.fact841 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic63 _ _ _ Shared03.fact94 Shared01.fact855 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : TopologyByExample.SoberSpace (sp24) :=
  propLogic63 _ _ _ Shared03.fact87 Shared01.fact851 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic55 _ _ _ Shared01.fact814 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic55 _ _ _ Shared01.fact848 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic55 _ _ _ Shared01.fact822 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic55 _ _ _ Shared01.fact829 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic63 _ _ _ Shared03.fact72 Shared01.fact836 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : ¬(CompactSpace (sp24)) :=
  propLogic54 _ _ _ Shared03.fact68 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : LocallyCompactSpace (sp24) :=
  propLogic63 _ _ _ Shared03.fact71 Shared01.fact846 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : PrespectralSpace (sp24) :=
  propLogic63 _ _ _ Shared03.fact69 Shared01.fact833 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic55 _ _ _ Shared01.fact831 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1285 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic54 _ _ _ Shared03.fact81 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1286 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic54 _ _ _ Shared03.fact79 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : ¬(Finite (sp24)) :=
  propLogic54 _ _ _ Shared03.fact75 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1288 : Countable (sp24) :=
  propLogic63 _ _ _ Shared03.fact73 Shared01.fact839 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1289 : FirstCountableTopology (sp24) :=
  propLogic63 _ _ _ Shared03.fact76 Shared01.fact845 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1290 : SecondCountableTopology (sp24) :=
  propLogic63 _ _ _ Shared03.fact86 Shared01.fact849 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1291 : BaireSpace (sp24) :=
  propLogic63 _ _ _ Shared03.fact62 Shared01.fact828 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1292 : T0Space (sp24) :=
  propLogic63 _ _ _ Shared03.fact89 Shared01.fact854 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : TopologyByExample.TDSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact90 Shared03.fact849 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1294 : ¬(T1Space (sp55)) :=
  propLogic44 _ _ _ Shared03.fact92 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact80 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1296 : ¬(T2Space (sp55)) :=
  propLogic44 _ _ _ Shared03.fact93 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1297 : TopologyByExample.DSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact74 Shared03.fact841 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1298 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact94 Shared00.fact1026 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1299 : TopologyByExample.SoberSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact87 Shared01.fact850 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic41 _ _ _ Shared02.fact775 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic41 _ _ _ Shared02.fact776 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic41 _ _ _ Shared01.fact821 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic41 _ _ _ Shared01.fact820 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact72 Shared03.fact834 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1305 : ¬(CompactSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact68 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1306 : LocallyCompactSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact71 Shared03.fact833 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1307 : PrespectralSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact69 Shared03.fact831 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1308 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact827 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1309 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact81 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact79 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1311 : ¬(Finite (sp55)) :=
  propLogic44 _ _ _ Shared03.fact75 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1312 : Countable (sp55) :=
  propLogic64 _ _ _ Shared03.fact73 Shared03.fact838 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1313 : FirstCountableTopology (sp55) :=
  propLogic64 _ _ _ Shared03.fact76 Shared01.fact842 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1314 : SecondCountableTopology (sp55) :=
  propLogic64 _ _ _ Shared03.fact86 Shared03.fact836 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1315 : BaireSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact62 Shared01.fact824 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1316 : T0Space (sp55) :=
  propLogic64 _ _ _ Shared03.fact89 Shared03.fact851 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1317 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic67 _ _ _ Shared02.fact500 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1318 : ¬(T1Space (sp2)) :=
  propLogic66 _ _ _ Shared00.fact929 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic66 _ _ _ Shared00.fact915 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1320 : ¬(T2Space (sp2)) :=
  propLogic66 _ _ _ Shared00.fact930 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1321 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic66 _ _ _ Shared00.fact911 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1322 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic66 _ _ _ Shared00.fact931 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1323 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic66 _ _ _ Shared00.fact926 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1324 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic67 _ _ _ Shared02.fact501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1325 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic65 _ _ _ Shared02.fact933 Shared00.fact923 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1326 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic67 _ _ _ Shared02.fact504 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1327 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic67 _ _ _ Shared02.fact503 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1328 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic65 _ _ _ Shared02.fact518 Shared00.fact908 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1329 : ¬(CompactSpace (sp2)) :=
  propLogic66 _ _ _ Shared00.fact903 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1330 : LocallyCompactSpace (sp2) :=
  propLogic65 _ _ _ Shared02.fact508 Shared00.fact917 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1331 : PrespectralSpace (sp2) :=
  propLogic65 _ _ _ Shared02.fact507 Shared00.fact906 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1332 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic66 _ _ _ Shared00.fact901 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1333 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic66 _ _ _ Shared00.fact919 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1334 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic66 _ _ _ Shared00.fact932 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1335 : ¬(Finite (sp2)) :=
  propLogic66 _ _ _ Shared00.fact912 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1336 : Countable (sp2) :=
  propLogic65 _ _ _ fact617 Shared00.fact910 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1337 : FirstCountableTopology (sp2) :=
  propLogic65 _ _ _ Shared02.fact522 Shared00.fact914 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1338 : SecondCountableTopology (sp2) :=
  propLogic65 _ _ _ Shared02.fact521 Shared00.fact925 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1339 : BaireSpace (sp2) :=
  propLogic65 _ _ _ Shared02.fact942 Shared00.fact899 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1340 : T0Space (sp2) :=
  propLogic65 _ _ _ Shared02.fact499 Shared00.fact928 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1341 : ¬(T1Space (sp13)) :=
  propLogic66 _ _ _ Shared01.fact654 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic66 _ _ _ Shared01.fact637 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1343 : ¬(T2Space (sp13)) :=
  propLogic66 _ _ _ Shared01.fact659 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1344 : TopologyByExample.DSpace (sp13) :=
  propLogic65 _ _ _ Shared02.fact997 Shared01.fact627 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1345 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic65 _ _ _ Shared02.fact510 Shared01.fact660 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1346 : TopologyByExample.SoberSpace (sp13) :=
  propLogic65 _ _ _ Shared02.fact509 Shared01.fact645 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic66 _ _ _ Shared01.fact661 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1348 : ¬(Finite (sp13)) :=
  propLogic66 _ _ _ Shared01.fact629 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1349 : BaireSpace (sp13) :=
  propLogic65 _ _ _ Shared02.fact942 Shared01.fact609 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1350 : TopologyByExample.TDSpace (sp36) :=
  propLogic69 _ _ fact627 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1351 : ¬(T1Space (sp36)) :=
  have h2958 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2958
  have h2957 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2958
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2957
  have _h2956 : Nonempty (sp61) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1352 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have h2963 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2963
  have h2962 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2963
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2962
  have _h2961 : Nonempty (sp61) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1353 : ¬(T2Space (sp36)) :=
  have h2968 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2968
  have h2967 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2968
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2967
  have _h2966 : Nonempty (sp61) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1354 : TopologyByExample.DSpace (sp36) :=
  propLogic69 _ _ fact631 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1355 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic79 _ _ fact632 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1356 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic79 _ _ fact633 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1357 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic93 _ _ fact634 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1358 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic94 _ _ _ fact635 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1359 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic79 _ _ fact636 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1360 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic79 _ _ fact637 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1361 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic69 _ _ fact638 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1362 : CompactSpace (sp36) :=
  propLogic69 _ _ fact639 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1363 : LocallyCompactSpace (sp36) :=
  propLogic69 _ _ fact640 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1364 : PrespectralSpace (sp36) :=
  propLogic69 _ _ fact641 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1365 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic79 _ _ fact642 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1366 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic79 _ _ fact643 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1367 : ¬(ZeroDimensionalSpace (sp36)) :=
  have h2999 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2999
  have h2998 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2999
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2998
  have _h2997 : Nonempty (sp61) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1368 : ¬(Finite (sp36)) :=
  propLogic79 _ _ fact645 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1369 : Countable (sp36) :=
  propLogic69 _ _ fact646 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1370 : FirstCountableTopology (sp36) :=
  propLogic69 _ _ fact647 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1371 : SecondCountableTopology (sp36) :=
  propLogic69 _ _ fact648 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1372 : BaireSpace (sp36) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1373 : T0Space (sp36) :=
  propLogic69 _ _ fact650 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1374 : TopologyByExample.TDSpace (sp58) :=
  propLogic27 _ _ Shared03.fact849 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1375 : ¬(T1Space (sp58)) :=
  have _h3016 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1376 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h3019 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1377 : ¬(T2Space (sp58)) :=
  have _h3022 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1378 : TopologyByExample.DSpace (sp58) :=
  propLogic27 _ _ Shared03.fact841 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1379 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic27 _ _ Shared00.fact1026 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1380 : TopologyByExample.SoberSpace (sp58) :=
  propLogic27 _ _ Shared01.fact850 («conditional_rule.open-extension-sober» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1381 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic38 _ _ Shared02.fact775 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1382 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic38 _ _ Shared02.fact776 («conditional_rule.open-extension-scott» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1383 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic38 _ _ Shared01.fact821 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1384 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic38 _ _ Shared01.fact820 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1385 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic27 _ _ Shared03.fact834 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1386 : CompactSpace (sp58) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1387 : LocallyCompactSpace (sp58) :=
  propLogic27 _ _ Shared03.fact833 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1388 : PrespectralSpace (sp58) :=
  propLogic27 _ _ Shared03.fact831 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1389 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic38 _ _ Shared03.fact827 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1390 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic38 _ _ Shared00.fact1024 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1391 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h3051 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1392 : ¬(Finite TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ Shared00.fact1024 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1393 : ¬(Finite (sp58)) :=
  propLogic38 _ _ fact1392 («conditional_rule.open-extension-finite» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1394 : Countable (sp58) :=
  propLogic27 _ _ Shared03.fact838 («conditional_rule.open-extension-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1395 : FirstCountableTopology (sp58) :=
  propLogic27 _ _ Shared01.fact842 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1396 : SecondCountableTopology (sp58) :=
  propLogic27 _ _ Shared03.fact836 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1397 : BaireSpace (sp58) :=
  propLogic27 _ _ Shared01.fact824 («conditional_rule.open-extension-baire» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1398 : T0Space (sp58) :=
  propLogic27 _ _ Shared03.fact851 («conditional_rule.open-extension-t0» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1399 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic55 _ _ _ Shared02.fact975 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1400 : ¬(T1Space (sp15)) :=
  propLogic54 _ _ _ Shared02.fact677 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic54 _ _ _ Shared02.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1402 : ¬(T2Space (sp15)) :=
  propLogic54 _ _ _ Shared02.fact679 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1403 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic55 _ _ _ Shared02.fact958 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1404 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic55 _ _ _ Shared02.fact981 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1405 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic55 _ _ _ Shared02.fact974 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1406 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic55 _ _ _ Shared02.fact940 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1407 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic63 _ _ _ Shared01.fact1166 Shared02.fact967 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1408 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic55 _ _ _ Shared02.fact941 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1409 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic55 _ _ _ Shared02.fact945 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1410 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact742 Shared02.fact956 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1411 : CompactSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact737 Shared02.fact950 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1412 : LocallyCompactSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact741 Shared02.fact965 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1413 : PrespectralSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact739 Shared02.fact952 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1414 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic54 _ _ _ Shared03.fact735 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1415 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic54 _ _ _ Shared03.fact755 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1416 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic54 _ _ _ Shared02.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1417 : ¬(Finite (sp15)) :=
  propLogic54 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1418 : Countable (sp43) :=
  propLogic63 _ _ _ fact617 Shared03.fact711 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1419 : Countable (sp15) :=
  propLogic63 _ _ _ Shared03.fact744 fact1418 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1420 : FirstCountableTopology (sp15) :=
  propLogic63 _ _ _ Shared03.fact750 Shared02.fact962 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1421 : SecondCountableTopology (sp15) :=
  propLogic63 _ _ _ Shared03.fact758 Shared02.fact970 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1422 : BaireSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact731 Shared02.fact944 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1423 : T0Space (sp15) :=
  propLogic63 _ _ _ Shared03.fact763 Shared02.fact976 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp43)))
private theorem fact1424 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic41 _ _ _ Shared02.fact500 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1425 : ¬(T1Space (sp52)) :=
  propLogic44 _ _ _ Shared02.fact677 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1426 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic44 _ _ _ Shared02.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1427 : ¬(T2Space (sp52)) :=
  propLogic44 _ _ _ Shared02.fact679 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1428 : TopologyByExample.DSpace (sp52) :=
  propLogic64 _ _ _ Shared03.fact746 Shared02.fact997 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1429 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic64 _ _ _ Shared00.fact323 Shared02.fact510 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1430 : TopologyByExample.SoberSpace (sp52) :=
  propLogic64 _ _ _ Shared03.fact760 Shared02.fact509 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1431 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic41 _ _ _ Shared02.fact501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1432 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic41 _ _ _ Shared02.fact504 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1433 : CompactSpace (sp52) :=
  propLogic64 _ _ _ Shared03.fact737 Shared02.fact515 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1434 : PrespectralSpace (sp52) :=
  propLogic64 _ _ _ Shared03.fact739 Shared02.fact507 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1435 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact755 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1436 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic44 _ _ _ Shared02.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1437 : ¬(Finite (sp52)) :=
  propLogic44 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1438 : Countable (sp52) :=
  propLogic64 _ _ _ Shared03.fact744 fact617 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1439 : BaireSpace (sp52) :=
  propLogic64 _ _ _ Shared03.fact731 Shared02.fact942 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1440 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic55 _ _ _ Shared02.fact975 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1441 : ¬(T1Space (sp14)) :=
  propLogic54 _ _ _ Shared03.fact92 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1442 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic54 _ _ _ Shared03.fact80 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1443 : ¬(T2Space (sp14)) :=
  propLogic54 _ _ _ Shared03.fact93 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1444 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic55 _ _ _ Shared02.fact958 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1445 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic55 _ _ _ Shared02.fact981 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1446 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic55 _ _ _ Shared02.fact974 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1447 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic55 _ _ _ Shared02.fact940 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1448 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic63 _ _ _ Shared03.fact85 Shared02.fact967 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1449 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic55 _ _ _ Shared02.fact941 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1450 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic55 _ _ _ Shared02.fact945 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1451 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic63 _ _ _ Shared03.fact72 Shared02.fact956 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1452 : ¬(CompactSpace (sp14)) :=
  propLogic54 _ _ _ Shared03.fact68 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1453 : LocallyCompactSpace (sp14) :=
  propLogic63 _ _ _ Shared03.fact71 Shared02.fact965 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1454 : PrespectralSpace (sp14) :=
  propLogic63 _ _ _ Shared03.fact69 Shared02.fact952 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1455 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic63 _ _ _ Shared03.fact65 Shared02.fact948 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1456 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic54 _ _ _ Shared03.fact81 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1457 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic54 _ _ _ Shared03.fact79 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1458 : ¬(Finite (sp14)) :=
  propLogic54 _ _ _ Shared03.fact75 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1459 : Countable (sp14) :=
  propLogic63 _ _ _ Shared03.fact73 fact1418 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1460 : FirstCountableTopology (sp14) :=
  propLogic63 _ _ _ Shared03.fact76 Shared02.fact962 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1461 : SecondCountableTopology (sp14) :=
  propLogic63 _ _ _ Shared03.fact86 Shared02.fact970 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1462 : BaireSpace (sp14) :=
  propLogic63 _ _ _ Shared03.fact62 Shared02.fact944 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1463 : T0Space (sp14) :=
  propLogic63 _ _ _ Shared03.fact89 Shared02.fact976 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1464 : TopologyByExample.DSpace (sp50) :=
  propLogic64 _ _ _ Shared03.fact74 Shared02.fact997 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1465 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic64 _ _ _ Shared03.fact94 Shared02.fact510 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1466 : TopologyByExample.SoberSpace (sp50) :=
  propLogic64 _ _ _ Shared03.fact87 Shared02.fact509 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1467 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic64 _ _ _ Shared03.fact65 Shared02.fact925 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1468 : Countable (sp50) :=
  propLogic64 _ _ _ Shared03.fact73 fact617 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1469 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic79 _ _ fact1440 («conditional_rule.open-extension-t-d» (X := (sp14)))
private theorem fact1470 : ¬(T1Space (sp4)) :=
  have h3211 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3211
  have _h3210 : Nonempty (sp14) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp14)))
private theorem fact1471 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have h3215 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3215
  have _h3214 : Nonempty (sp14) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp14)))
private theorem fact1472 : ¬(T2Space (sp4)) :=
  have h3219 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3219
  have _h3218 : Nonempty (sp14) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp14)))
private theorem fact1473 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic79 _ _ fact1444 («conditional_rule.open-extension-d-space» (X := (sp14)))
private theorem fact1474 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic79 _ _ fact1445 («conditional_rule.open-extension-well-filtered» (X := (sp14)))
private theorem fact1475 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic79 _ _ fact1446 («conditional_rule.open-extension-sober» (X := (sp14)))
private theorem fact1476 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic79 _ _ fact1447 («conditional_rule.open-extension-alexandrov» (X := (sp14)))
private theorem fact1477 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic69 _ _ fact1448 («conditional_rule.open-extension-scott» (X := (sp14)))
private theorem fact1478 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic79 _ _ fact1449 («conditional_rule.open-extension-b-space» (X := (sp14)))
private theorem fact1479 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic79 _ _ fact1450 («conditional_rule.open-extension-c-space» (X := (sp14)))
private theorem fact1480 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic69 _ _ fact1451 («conditional_rule.open-extension-core-compact» (X := (sp14)))
private theorem fact1481 : CompactSpace (sp4) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp14)))
private theorem fact1482 : LocallyCompactSpace (sp4) :=
  propLogic69 _ _ fact1453 («conditional_rule.open-extension-locally-compact» (X := (sp14)))
private theorem fact1483 : PrespectralSpace (sp4) :=
  propLogic69 _ _ fact1454 («conditional_rule.open-extension-compact-open-basis» (X := (sp14)))
private theorem fact1484 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic69 _ _ fact1455 («conditional_rule.open-extension-coherent» (X := (sp14)))
private theorem fact1485 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic79 _ _ fact1456 («conditional_rule.open-extension-noetherian» (X := (sp14)))
private theorem fact1486 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h3249 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3249
  have _h3248 : Nonempty (sp14) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1487 : ¬(Finite (sp4)) :=
  propLogic79 _ _ fact1458 («conditional_rule.open-extension-finite» (X := (sp14)))
private theorem fact1488 : Countable (sp4) :=
  propLogic69 _ _ fact1459 («conditional_rule.open-extension-countable» (X := (sp14)))
private theorem fact1489 : FirstCountableTopology (sp4) :=
  propLogic69 _ _ fact1460 («conditional_rule.open-extension-first-countable» (X := (sp14)))
private theorem fact1490 : SecondCountableTopology (sp4) :=
  propLogic69 _ _ fact1461 («conditional_rule.open-extension-second-countable» (X := (sp14)))
private theorem fact1491 : BaireSpace (sp4) :=
  propLogic69 _ _ fact1462 («conditional_rule.open-extension-baire» (X := (sp14)))
private theorem fact1492 : T0Space (sp4) :=
  propLogic69 _ _ fact1463 («conditional_rule.open-extension-t0» (X := (sp14)))
private theorem fact1493 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic79 _ _ Shared00.fact840 («conditional_rule.open-extension-t-d» (X := (sp50)))
private theorem fact1494 : ¬(T1Space (sp28)) :=
  have h3267 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3267
  have _h3266 : Nonempty (sp50) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact1495 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have h3271 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3271
  have _h3270 : Nonempty (sp50) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact1496 : ¬(T2Space (sp28)) :=
  have h3275 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3275
  have _h3274 : Nonempty (sp50) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact1497 : TopologyByExample.DSpace (sp28) :=
  propLogic69 _ _ fact1464 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact1498 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic69 _ _ fact1465 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact1499 : TopologyByExample.SoberSpace (sp28) :=
  propLogic69 _ _ fact1466 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact1500 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic79 _ _ Shared00.fact793 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact1501 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic69 _ _ Shared00.fact836 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact1502 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic79 _ _ Shared00.fact796 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact1503 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic79 _ _ Shared00.fact801 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact1504 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic69 _ _ Shared00.fact816 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact1505 : CompactSpace (sp28) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact1506 : LocallyCompactSpace (sp28) :=
  propLogic69 _ _ Shared00.fact829 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact1507 : PrespectralSpace (sp28) :=
  propLogic69 _ _ Shared00.fact811 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact1508 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic69 _ _ fact1467 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact1509 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic79 _ _ Shared00.fact831 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact1510 : ¬(ZeroDimensionalSpace (sp28)) :=
  have h3305 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3305
  have _h3304 : Nonempty (sp50) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1511 : ¬(Finite (sp28)) :=
  propLogic79 _ _ Shared00.fact818 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact1512 : Countable (sp28) :=
  propLogic69 _ _ fact1468 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact1513 : FirstCountableTopology (sp28) :=
  propLogic69 _ _ Shared00.fact822 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact1514 : SecondCountableTopology (sp28) :=
  propLogic69 _ _ Shared00.fact839 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact1515 : BaireSpace (sp28) :=
  propLogic69 _ _ Shared00.fact800 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact1516 : T0Space (sp28) :=
  propLogic69 _ _ Shared00.fact842 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact1517 : TopologicalSpace.NoetherianSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact506 Shared03.fact974 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
-- 00000000000111010000000: sum(torus, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact13, fact14, fact16, fact21, fact22, fact26, fact27, fact28, fact29, fact30, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (47104 : Nat).testBit i.val) :=
  Core.mk_realises 47104 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact13) (dec_true fact14) (dec_true fact16) (dec_false fact21) (dec_true fact22) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47104 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact33, realises98⟩
-- 10000000000111010000000: sum(torus, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (47105 : Nat).testBit i.val) :=
  Core.mk_realises 47105 (dec_true fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_false fact48) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47105 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact57, realises99⟩
-- 00001000000111010000000: sum(torus, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (47120 : Nat).testBit i.val) :=
  Core.mk_realises 47120 (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_false fact72) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47120 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact81, realises100⟩
-- 11001000000111010000000: sum(torus, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (47123 : Nat).testBit i.val) :=
  Core.mk_realises 47123 (dec_true fact82) (dec_true fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_true fact93) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47123 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact105, realises102⟩
-- 00000000000000000001000: sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact129, realises131⟩
-- 00001000000000000001000: product(two-limit-sequence, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (524304 : Nat).testBit i.val) :=
  Core.mk_realises 524304 (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524304 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact153, realises133⟩
-- 11001000000000000001000: sum(rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact171, fact172, fact174, fact175, fact176, fact177, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524307 : Nat).testBit i.val) :=
  Core.mk_realises 524307 (dec_true fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact171) (dec_false fact172) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524307 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact179, realises135⟩
-- 00000000000010000001000: open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact203, realises144⟩
-- 00001000000010000001000: open-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (528400 : Nat).testBit i.val) :=
  Core.mk_realises 528400 (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact227, realises146⟩
-- 11001000000111100001000: product(two-limit-sequence, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact850, Shared03.fact853, Shared03.fact844, Shared03.fact854, Shared03.fact842, Shared03.fact855, Shared03.fact848, Shared03.fact823, Shared03.fact846, Shared03.fact824, Shared03.fact826, Shared03.fact835, Shared03.fact830, Shared03.fact845, Shared03.fact832, Shared03.fact828, fact170, Shared03.fact856, fact173, Shared03.fact839, Shared03.fact843, Shared03.fact847, Shared03.fact825⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555027 : Nat).testBit i.val) :=
  Core.mk_realises 555027 (dec_true Shared03.fact850) (dec_true Shared03.fact853) (dec_false Shared03.fact844) (dec_false Shared03.fact854) (dec_true Shared03.fact842) (dec_false Shared03.fact855) (dec_false Shared03.fact848) (dec_false Shared03.fact823) (dec_false Shared03.fact846) (dec_false Shared03.fact824) (dec_false Shared03.fact826) (dec_true Shared03.fact835) (dec_true Shared03.fact830) (dec_true Shared03.fact845) (dec_true Shared03.fact832) (dec_false Shared03.fact828) (dec_false fact170) (dec_false Shared03.fact856) (dec_false fact173) (dec_true Shared03.fact839) (dec_false Shared03.fact843) (dec_false Shared03.fact847) (dec_false Shared03.fact825)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555027 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact852, realises165⟩
-- 00000000100101000000100: sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact237, fact238, fact240, fact242, fact243, fact245, fact246, fact248, fact249, fact250, fact251, fact252, fact254, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  Core.mk_realises 1059072 (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true fact237) (dec_false fact238) (dec_false fact240) (dec_true fact242) (dec_false fact243) (dec_true fact245) (dec_false fact246) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact254) (dec_false fact256) (dec_false fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact259, realises232⟩
-- 00000000100111000000100: open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness240 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) := ⟨fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises240 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  Core.mk_realises 1063168 (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_true fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact283, realises240⟩
-- 00000000100101100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness248 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact293, fact294, fact296, fact297, fact298, fact300, fact301, fact303, fact304, fact306, fact307, fact308, fact310, fact311, fact312, fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises248 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  Core.mk_realises 1075456 (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact293) (dec_true fact294) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_false fact300) (dec_true fact301) (dec_true fact303) (dec_false fact304) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact314, realises248⟩
-- 10000000000111010000100: sum(torus, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness288 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact324, fact325, fact328, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact342, fact343, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises288 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1095681 : Nat).testBit i.val) :=
  Core.mk_realises 1095681 (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact324) (dec_false fact325) (dec_false fact328) (dec_false fact331) (dec_true fact332) (dec_true fact333) (dec_true fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact342) (dec_false fact343) (dec_false fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow288 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095681 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact345, realises288⟩
-- 00000000100101110000100: sum(discrete-reals, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness300 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact346, fact348, fact350, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact367, fact368, fact369, fact370, fact371, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises300 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  Core.mk_realises 1108224 (dec_false fact346) (dec_false fact348) (dec_false fact350) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_true fact362) (dec_true fact363) (dec_true fact364) (dec_false fact365) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact373, realises300⟩
-- 00000000100101000000110: sum(real-scott, sum(poset-two-zeros, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness344 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact383, fact384, fact386, fact388, fact389, fact391, fact392, fact394, fact395, fact396, fact397, fact398, fact400, fact402, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises344 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3156224 : Nat).testBit i.val) :=
  Core.mk_realises 3156224 (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact383) (dec_false fact384) (dec_false fact386) (dec_true fact388) (dec_false fact389) (dec_true fact391) (dec_false fact392) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact400) (dec_true fact402) (dec_false fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow344 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact405, realises344⟩
-- 10001000000111000000110: sum(torus, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness350 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact430, fact431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises350 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3160081 : Nat).testBit i.val) :=
  Core.mk_realises 3160081 (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_true fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_true fact430) (dec_false fact431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow350 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160081 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact432, realises350⟩
-- 11001000000111000000110: sum(torus, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness351 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises351 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160083 : Nat).testBit i.val) :=
  Core.mk_realises 3160083 (dec_true fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_true fact445) (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_true fact454) (dec_false fact455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow351 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160083 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact456, realises351⟩
-- 00000000100111000000110: open-extension(sum(real-scott, sum(poset-two-zeros, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness352 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises352 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (3160320 : Nat).testBit i.val) :=
  Core.mk_realises 3160320 (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_true fact468) (dec_true fact469) (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_true fact478) (dec_false fact479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow352 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact480, realises352⟩
-- 00000000100101010000110: sum(real-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness392 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨Shared00.fact982, fact481, fact482, fact483, Shared00.fact977, Shared00.fact984, Shared00.fact981, Shared00.fact968, Shared00.fact980, Shared00.fact969, Shared00.fact971, Shared00.fact976, Shared00.fact974, Shared00.fact979, Shared00.fact975, Shared00.fact973, fact484, fact485, fact486, fact487, Shared00.fact978, fact488, Shared00.fact970⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises392 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (3188992 : Nat).testBit i.val) :=
  Core.mk_realises 3188992 (dec_false Shared00.fact982) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false Shared00.fact977) (dec_false Shared00.fact984) (dec_false Shared00.fact981) (dec_false Shared00.fact968) (dec_true Shared00.fact980) (dec_false Shared00.fact969) (dec_false Shared00.fact971) (dec_true Shared00.fact976) (dec_false Shared00.fact974) (dec_true Shared00.fact979) (dec_false Shared00.fact975) (dec_true Shared00.fact973) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true Shared00.fact978) (dec_true fact488) (dec_false Shared00.fact970)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow392 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared00.fact983, realises392⟩
-- 10000000000111010000110: sum(torus, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness396 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises396 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3192833 : Nat).testBit i.val) :=
  Core.mk_realises 3192833 (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_true fact503) (dec_true fact504) (dec_false fact505) (dec_true fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_true fact512) (dec_false fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow396 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192833 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact514, realises396⟩
-- 00001000000111010000110: sum(torus, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness397 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises397 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3192848 : Nat).testBit i.val) :=
  Core.mk_realises 3192848 (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_true fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_true fact526) (dec_true fact527) (dec_true fact528) (dec_false fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_true fact536) (dec_false fact537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow397 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192848 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact538, realises397⟩
-- 11001000000111010000110: sum(torus, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness399 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) := ⟨fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises399 : Core.studyRow ((Circle × Circle) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3192851 : Nat).testBit i.val) :=
  Core.mk_realises 3192851 (dec_true fact539) (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_true fact550) (dec_true fact551) (dec_true fact552) (dec_false fact553) (dec_true fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_true fact560) (dec_false fact561)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow399 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192851 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (CofiniteTopology ℕ)), inferInstance, fact562, realises399⟩
-- 00000000100111010000110: open-extension(sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness400 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises400 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3193088 : Nat).testBit i.val) :=
  Core.mk_realises 3193088 (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_true fact571) (dec_false fact572) (dec_false fact573) (dec_true fact574) (dec_true fact575) (dec_true fact576) (dec_false fact577) (dec_true fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_true fact583) (dec_true fact584) (dec_false fact585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow400 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact586, realises400⟩
-- 00000000100101100001110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness439 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact596, fact598, fact600, fact602, fact604, fact606, fact608, fact610, fact612, fact614, fact615, fact616, fact619, fact621, fact623, fact624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises439 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3696896 : Nat).testBit i.val) :=
  Core.mk_realises 3696896 (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact596) (dec_true fact598) (dec_false fact600) (dec_false fact602) (dec_true fact604) (dec_false fact606) (dec_true fact608) (dec_true fact610) (dec_false fact612) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_true fact619) (dec_true fact621) (dec_true fact623) (dec_false fact624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow439 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact626, realises439⟩
-- 11001000000111100001110: sum(cofinite-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness448 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises448 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (3700755 : Nat).testBit i.val) :=
  Core.mk_realises 3700755 (dec_true fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_true fact639) (dec_true fact640) (dec_true fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true fact646) (dec_true fact647) (dec_true fact648) (dec_false fact649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow448 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700755 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact650, realises448⟩
-- 00000000100111100001110: sum(poset-two-zeros, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness449 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact671, fact672, fact673, fact674⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises449 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3700992 : Nat).testBit i.val) :=
  Core.mk_realises 3700992 (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_true fact662) (dec_true fact663) (dec_true fact664) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact671) (dec_true fact672) (dec_true fact673) (dec_false fact674)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow449 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact675, realises449⟩
-- 00000000100101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness473 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises473 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3729664 : Nat).testBit i.val) :=
  Core.mk_realises 3729664 (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686) (dec_true fact687) (dec_false fact688) (dec_true fact689) (dec_true fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695) (dec_true fact696) (dec_true fact697) (dec_false fact698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow473 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact699, realises473⟩
-- 00000000100111110001110: open-extension(sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness483 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises483 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (3733760 : Nat).testBit i.val) :=
  Core.mk_realises 3733760 (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_true fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_false fact722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow483 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact723, realises483⟩
-- 00000000100111111001110: sum(nat-upper-alexandrov, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness493 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨Shared02.fact937, fact347, fact349, fact351, Shared02.fact930, Shared02.fact939, Shared02.fact936, Shared02.fact921, Shared02.fact934, Shared02.fact922, Shared02.fact924, Shared02.fact929, Shared02.fact927, Shared02.fact932, Shared02.fact928, Shared02.fact926, fact724, fact366, fact725, fact670, Shared02.fact931, Shared02.fact935, Shared02.fact923⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises493 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (3799296 : Nat).testBit i.val) :=
  Core.mk_realises 3799296 (dec_false Shared02.fact937) (dec_false fact347) (dec_false fact349) (dec_false fact351) (dec_false Shared02.fact930) (dec_false Shared02.fact939) (dec_false Shared02.fact936) (dec_false Shared02.fact921) (dec_true Shared02.fact934) (dec_false Shared02.fact922) (dec_false Shared02.fact924) (dec_true Shared02.fact929) (dec_true Shared02.fact927) (dec_true Shared02.fact932) (dec_true Shared02.fact928) (dec_true Shared02.fact926) (dec_true fact724) (dec_false fact366) (dec_false fact725) (dec_true fact670) (dec_true Shared02.fact931) (dec_true Shared02.fact935) (dec_false Shared02.fact923)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow493 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact938, realises493⟩
-- 11001000000111000000001: sum(torus, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness543 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises543 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208659 : Nat).testBit i.val) :=
  Core.mk_realises 4208659 (dec_true fact726) (dec_true fact727) (dec_false fact728) (dec_false fact729) (dec_true fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_true fact738) (dec_true fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_true fact748)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow543 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208659 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact749, realises543⟩
-- 10001110000101100000001: product(thomas-plank, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness558 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact750, fact751, fact752, fact753, fact754, fact756, fact755, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises558 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4221041 : Nat).testBit i.val) :=
  Core.mk_realises 4221041 (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_true fact756) (dec_true fact755) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_true fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow558 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221041 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact773, realises558⟩
-- 00000000000111010000001: sum(torus, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness622 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises622 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4241408 : Nat).testBit i.val) :=
  Core.mk_realises 4241408 (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_true fact786) (dec_true fact787) (dec_false fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow622 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241408 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact797, realises622⟩
-- 10000000000111010000001: closed-extension(sum(torus, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness623 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises623 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4241409 : Nat).testBit i.val) :=
  Core.mk_realises 4241409 (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809) (dec_true fact810) (dec_true fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow623 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact821, realises623⟩
-- 00001000000111010000001: sum(torus, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness624 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises624 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4241424 : Nat).testBit i.val) :=
  Core.mk_realises 4241424 (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_true fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833) (dec_true fact834) (dec_true fact835) (dec_false fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_true fact844)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow624 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241424 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact845, realises624⟩
-- 11001000000111010000001: sum(torus, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness626 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) := ⟨fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises626 : Core.studyRow ((Circle × Circle) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4241427 : Nat).testBit i.val) :=
  Core.mk_realises 4241427 (dec_true fact846) (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_true fact857) (dec_true fact858) (dec_true fact859) (dec_false fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow626 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241427 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (CofiniteTopology ℝ)), inferInstance, fact869, realises626⟩
-- 00001110000111010000001: sum(torus, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness627 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises627 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4241520 : Nat).testBit i.val) :=
  Core.mk_realises 4241520 (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874) (dec_true fact875) (dec_true fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881) (dec_true fact882) (dec_true fact883) (dec_false fact884) (dec_true fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow627 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241520 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact893, realises627⟩
-- 00000000000000000001001: closed-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness673 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises673 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_true fact916)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow673 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact917, realises673⟩
-- 00001000000000000001001: closed-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness675 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises675 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  Core.mk_realises 4718608 (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow675 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact941, realises675⟩
-- 00000000000010000001001: closed-extension(open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness684 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact942, fact944, fact946, fact950, fact943, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact945, fact961, fact968, fact969, fact970, fact966, fact971, fact972⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises684 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  Core.mk_realises 4722688 (dec_false fact942) (dec_false fact944) (dec_false fact946) (dec_false fact950) (dec_false fact943) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_true fact958) (dec_false fact959) (dec_false fact960) (dec_false fact945) (dec_false fact961) (dec_false fact968) (dec_false fact969) (dec_true fact970) (dec_false fact966) (dec_false fact971) (dec_true fact972)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow684 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact973, realises684⟩
-- 00001000000010000001001: closed-extension(open-extension(product(two-limit-sequence, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness686 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact974, fact975, fact977, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact976, fact993, fact1000, fact1001, fact1002, fact998, fact1003, fact1004⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises686 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  Core.mk_realises 4722704 (dec_false fact974) (dec_false fact975) (dec_false fact977) (dec_false fact981) (dec_true fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990) (dec_false fact991) (dec_false fact992) (dec_false fact976) (dec_false fact993) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact998) (dec_false fact1003) (dec_true fact1004)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow686 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1005, realises686⟩
-- 10000000000111000000101: sum(torus, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness769 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises769 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5257217 : Nat).testBit i.val) :=
  Core.mk_realises 5257217 (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_true fact1017) (dec_true fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_false fact1027) (dec_true fact1028)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow769 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257217 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1029, realises769⟩
-- 00000000100101100000101: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness787 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises787 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  Core.mk_realises 5269760 (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_false fact1042) (dec_true fact1043) (dec_true fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1051) (dec_true fact1052)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow787 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1053, realises787⟩
-- 00001110100101100000101: sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness788 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact284, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact292, fact236, fact295, fact239, fact241, fact299, fact244, fact302, fact247, fact305, fact1060, fact1061, fact309, fact253, fact255, fact1062⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises788 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  Core.mk_realises 5269872 (dec_false fact284) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057) (dec_true fact1058) (dec_true fact1059) (dec_false fact292) (dec_true fact236) (dec_false fact295) (dec_false fact239) (dec_true fact241) (dec_false fact299) (dec_true fact244) (dec_true fact302) (dec_false fact247) (dec_false fact305) (dec_false fact1060) (dec_false fact1061) (dec_false fact309) (dec_true fact253) (dec_false fact255) (dec_true fact1062)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow788 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact258, realises788⟩
-- 00000000000111010000101: sum(torus, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness837 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises837 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  Core.mk_realises 5289984 (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_true fact1074) (dec_true fact1075) (dec_true fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_false fact1084) (dec_true fact1085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow837 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1086, realises837⟩
-- 10000000000111010000101: sum(torus, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness838 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises838 : Core.studyRow ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  Core.mk_realises 5289985 (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_true fact1099) (dec_true fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_false fact1108) (dec_true fact1109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow838 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1110, realises838⟩
-- 00000000100101110000101: sum(discrete-reals, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness855 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises855 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  Core.mk_realises 5302528 (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_true fact1124) (dec_true fact1125) (dec_true fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_true fact1133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow855 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1134, realises855⟩
-- 00001110100101110000101: sum(discrete-reals, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness856 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared01.fact958, Shared01.fact962, Shared01.fact940, Shared01.fact964, fact1135, fact1136, fact1137, Shared01.fact908, Shared01.fact954, Shared01.fact911, Shared01.fact917, Shared01.fact930, Shared01.fact920, Shared01.fact941, fact1138, fact1139, Shared01.fact943, Shared01.fact967, Shared01.fact933, Shared01.fact932, Shared01.fact937, Shared01.fact957, Shared01.fact916⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises856 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  Core.mk_realises 5302640 (dec_false Shared01.fact958) (dec_false Shared01.fact962) (dec_false Shared01.fact940) (dec_false Shared01.fact964) (dec_true fact1135) (dec_true fact1136) (dec_true fact1137) (dec_false Shared01.fact908) (dec_true Shared01.fact954) (dec_false Shared01.fact911) (dec_false Shared01.fact917) (dec_true Shared01.fact930) (dec_false Shared01.fact920) (dec_true Shared01.fact941) (dec_true fact1138) (dec_true fact1139) (dec_false Shared01.fact943) (dec_false Shared01.fact967) (dec_false Shared01.fact933) (dec_false Shared01.fact932) (dec_true Shared01.fact937) (dec_false Shared01.fact957) (dec_true Shared01.fact916)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow856 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared01.fact960, realises856⟩
-- 00000000000111111000101: product(closed-ray-omega-one, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness877 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared02.fact527, fact1140, fact1141, fact1142, Shared02.fact520, Shared02.fact529, Shared02.fact526, Shared02.fact502, Shared02.fact525, Shared02.fact505, Shared02.fact512, Shared02.fact519, Shared02.fact516, Shared02.fact524, Shared02.fact517, Shared02.fact514, Shared02.fact513, fact1143, fact1144, fact1145, Shared02.fact523, fact1146, Shared02.fact511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises877 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5371904 : Nat).testBit i.val) :=
  Core.mk_realises 5371904 (dec_false Shared02.fact527) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false Shared02.fact520) (dec_false Shared02.fact529) (dec_false Shared02.fact526) (dec_false Shared02.fact502) (dec_false Shared02.fact525) (dec_false Shared02.fact505) (dec_false Shared02.fact512) (dec_true Shared02.fact519) (dec_true Shared02.fact516) (dec_true Shared02.fact524) (dec_true Shared02.fact517) (dec_true Shared02.fact514) (dec_true Shared02.fact513) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true Shared02.fact523) (dec_false fact1146) (dec_true Shared02.fact511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow877 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371904 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact528, realises877⟩
-- 10001000000111000000111: closed-extension(sum(torus, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness918 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises918 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354385 : Nat).testBit i.val) :=
  Core.mk_realises 7354385 (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_true fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_true fact1168) (dec_true fact1169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow918 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1170, realises918⟩
-- 10000000000111010000111: sum(torus, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness979 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises979 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7387137 : Nat).testBit i.val) :=
  Core.mk_realises 7387137 (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182) (dec_true fact1183) (dec_true fact1184) (dec_false fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_true fact1192) (dec_true fact1193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow979 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387137 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1194, realises979⟩
-- 00001000000111010000111: closed-extension(sum(torus, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness980 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises980 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7387152 : Nat).testBit i.val) :=
  Core.mk_realises 7387152 (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_true fact1207) (dec_true fact1208) (dec_false fact1209) (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_true fact1216) (dec_true fact1217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow980 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1218, realises980⟩
-- 10001000000111010000111: closed-extension(sum(torus, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness981 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises981 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7387153 : Nat).testBit i.val) :=
  Core.mk_realises 7387153 (dec_true fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_true fact1231) (dec_true fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239) (dec_true fact1240) (dec_true fact1241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow981 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1242, realises981⟩
-- 00001110000111010000111: sum(torus, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness982 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises982 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7387248 : Nat).testBit i.val) :=
  Core.mk_realises 7387248 (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_true fact1248) (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_true fact1255) (dec_true fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_true fact1263) (dec_true fact1264) (dec_true fact1265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow982 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387248 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1266, realises982⟩
-- 11111110000111010000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness984 : (TopologyByExample.TDSpace (Circle × Circle)) ∧ (T1Space (Circle × Circle)) ∧ (TopologyByExample.KCSpace (Circle × Circle)) ∧ (T2Space (Circle × Circle)) ∧ (TopologyByExample.DSpace (Circle × Circle)) ∧ (TopologyByExample.WellFilteredSpace (Circle × Circle)) ∧ (TopologyByExample.SoberSpace (Circle × Circle)) ∧ (¬(AlexandrovDiscrete (Circle × Circle))) ∧ (¬(TopologyByExample.ScottTopologySpace (Circle × Circle))) ∧ (¬(TopologyByExample.BSpace (Circle × Circle))) ∧ (¬(TopologyByExample.CSpace (Circle × Circle))) ∧ (TopologyByExample.CoreCompactSpace (Circle × Circle)) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (¬(PrespectralSpace (Circle × Circle))) ∧ (TopologyByExample.CoherentSpace (Circle × Circle)) ∧ (¬(TopologicalSpace.NoetherianSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(Finite (Circle × Circle))) ∧ (¬(Countable (Circle × Circle))) ∧ (FirstCountableTopology (Circle × Circle)) ∧ (SecondCountableTopology (Circle × Circle)) ∧ (BaireSpace (Circle × Circle)) := ⟨Shared03.fact1028, Shared03.fact1031, Shared03.fact1014, Shared03.fact1013, Shared03.fact1024, Shared03.fact1032, Shared03.fact1026, fact323, fact498, fact327, fact330, fact12, Shared03.fact1016, fact15, fact20, Shared03.fact1015, fact25, fact1267, fact1268, Shared03.fact1021, fact341, fact429, Shared03.fact1012⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises984 : Core.studyRow (Circle × Circle) = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  Core.mk_realises 7387263 (dec_true Shared03.fact1028) (dec_true Shared03.fact1031) (dec_true Shared03.fact1014) (dec_true Shared03.fact1013) (dec_true Shared03.fact1024) (dec_true Shared03.fact1032) (dec_true Shared03.fact1026) (dec_false fact323) (dec_false fact498) (dec_false fact327) (dec_false fact330) (dec_true fact12) (dec_true Shared03.fact1016) (dec_true fact15) (dec_false fact20) (dec_true Shared03.fact1015) (dec_false fact25) (dec_false fact1267) (dec_false fact1268) (dec_false Shared03.fact1021) (dec_true fact341) (dec_true fact429) (dec_true Shared03.fact1012)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow984 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, Shared03.fact1030, realises984⟩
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
theorem witness1036 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact587, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact595, fact597, fact599, fact601, fact603, fact605, fact607, fact609, fact611, fact613, fact1347, fact1348, fact618, fact620, fact622, fact1349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1036 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7891312 : Nat).testBit i.val) :=
  Core.mk_realises 7891312 (dec_false fact587) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_true fact1345) (dec_true fact1346) (dec_false fact595) (dec_true fact597) (dec_false fact599) (dec_false fact601) (dec_true fact603) (dec_false fact605) (dec_true fact607) (dec_true fact609) (dec_false fact611) (dec_false fact613) (dec_false fact1347) (dec_false fact1348) (dec_true fact618) (dec_true fact620) (dec_true fact622) (dec_true fact1349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1036 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact625, realises1036⟩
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
theorem witness1049 : (TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence) ∧ (T1Space TopologyByExample.TwoLimitSequence) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(T2Space TopologyByExample.TwoLimitSequence)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoLimitSequence) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence) ∧ (CompactSpace TopologyByExample.TwoLimitSequence) ∧ (LocallyCompactSpace TopologyByExample.TwoLimitSequence) ∧ (PrespectralSpace TopologyByExample.TwoLimitSequence) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(Finite TopologyByExample.TwoLimitSequence)) ∧ (Countable TopologyByExample.TwoLimitSequence) ∧ (FirstCountableTopology TopologyByExample.TwoLimitSequence) ∧ (SecondCountableTopology TopologyByExample.TwoLimitSequence) ∧ (BaireSpace TopologyByExample.TwoLimitSequence) := ⟨Shared03.fact849, Shared03.fact840, Shared00.fact692, Shared00.fact703, Shared03.fact841, Shared00.fact1026, Shared01.fact850, Shared02.fact775, Shared02.fact776, Shared01.fact821, Shared01.fact820, Shared03.fact834, Shared03.fact829, Shared03.fact833, Shared03.fact831, Shared03.fact827, Shared00.fact1024, Shared00.fact707, fact1392, Shared03.fact838, Shared01.fact842, Shared03.fact836, Shared01.fact824⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1049 : Core.studyRow (TopologyByExample.TwoLimitSequence) = (fun i ↦ (7895155 : Nat).testBit i.val) :=
  Core.mk_realises 7895155 (dec_true Shared03.fact849) (dec_true Shared03.fact840) (dec_false Shared00.fact692) (dec_false Shared00.fact703) (dec_true Shared03.fact841) (dec_true Shared00.fact1026) (dec_true Shared01.fact850) (dec_false Shared02.fact775) (dec_false Shared02.fact776) (dec_false Shared01.fact821) (dec_false Shared01.fact820) (dec_true Shared03.fact834) (dec_true Shared03.fact829) (dec_true Shared03.fact833) (dec_true Shared03.fact831) (dec_false Shared03.fact827) (dec_false Shared00.fact1024) (dec_false Shared00.fact707) (dec_false fact1392) (dec_true Shared03.fact838) (dec_true Shared01.fact842) (dec_true Shared03.fact836) (dec_true Shared01.fact824)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1049 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895155 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoLimitSequence), inferInstance, Shared03.fact851, realises1049⟩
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
theorem witness1051 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact382, fact1432, fact385, fact387, fact1433, fact390, fact1434, fact393, fact1435, fact1436, fact1437, fact1438, fact399, fact401, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1051 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7895408 : Nat).testBit i.val) :=
  Core.mk_realises 7895408 (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_true fact1429) (dec_true fact1430) (dec_false fact1431) (dec_true fact382) (dec_false fact1432) (dec_false fact385) (dec_true fact387) (dec_true fact1433) (dec_true fact390) (dec_true fact1434) (dec_false fact393) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_true fact399) (dec_true fact401) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1051 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact404, realises1051⟩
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
theorem witness1078 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared00.fact840, Shared00.fact847, Shared00.fact828, Shared00.fact852, fact1464, fact1465, fact1466, Shared00.fact793, Shared00.fact836, Shared00.fact796, Shared00.fact801, Shared00.fact816, Shared00.fact805, Shared00.fact829, Shared00.fact811, fact1467, Shared00.fact831, Shared00.fact853, Shared00.fact818, fact1468, Shared00.fact822, Shared00.fact839, Shared00.fact800⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1078 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7924080 : Nat).testBit i.val) :=
  Core.mk_realises 7924080 (dec_false Shared00.fact840) (dec_false Shared00.fact847) (dec_false Shared00.fact828) (dec_false Shared00.fact852) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466) (dec_false Shared00.fact793) (dec_true Shared00.fact836) (dec_false Shared00.fact796) (dec_false Shared00.fact801) (dec_true Shared00.fact816) (dec_false Shared00.fact805) (dec_true Shared00.fact829) (dec_true Shared00.fact811) (dec_true fact1467) (dec_false Shared00.fact831) (dec_false Shared00.fact853) (dec_false Shared00.fact818) (dec_true fact1468) (dec_true Shared00.fact822) (dec_true Shared00.fact839) (dec_true Shared00.fact800)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1078 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7924080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared00.fact842, realises1078⟩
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
theorem witness1104 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨Shared02.fact975, Shared02.fact978, Shared02.fact964, Shared02.fact980, Shared02.fact958, Shared02.fact981, Shared02.fact974, Shared02.fact940, Shared02.fact967, Shared02.fact941, Shared02.fact945, Shared02.fact956, Shared02.fact950, Shared02.fact965, Shared02.fact952, Shared02.fact948, fact1517, Shared02.fact984, Shared02.fact960, fact1418, Shared02.fact962, Shared02.fact970, Shared02.fact944⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1104 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7993600 : Nat).testBit i.val) :=
  Core.mk_realises 7993600 (dec_false Shared02.fact975) (dec_false Shared02.fact978) (dec_false Shared02.fact964) (dec_false Shared02.fact980) (dec_false Shared02.fact958) (dec_false Shared02.fact981) (dec_false Shared02.fact974) (dec_false Shared02.fact940) (dec_true Shared02.fact967) (dec_false Shared02.fact941) (dec_false Shared02.fact945) (dec_true Shared02.fact956) (dec_true Shared02.fact950) (dec_true Shared02.fact965) (dec_true Shared02.fact952) (dec_true Shared02.fact948) (dec_true fact1517) (dec_false Shared02.fact984) (dec_false Shared02.fact960) (dec_true fact1418) (dec_true Shared02.fact962) (dec_true Shared02.fact970) (dec_true Shared02.fact944)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared02.fact976, realises1104⟩
-- 00001110100111111001111: two-chains-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1105 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoChainsTopScottSpace)) ∧ (Countable TopologyByExample.TwoChainsTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace) ∧ (BaireSpace TopologyByExample.TwoChainsTopScottSpace) := ⟨Shared02.fact500, Shared02.fact1000, Shared02.fact999, Shared02.fact1001, Shared02.fact997, Shared02.fact510, Shared02.fact509, Shared02.fact501, Shared02.fact933, Shared02.fact504, Shared02.fact503, Shared02.fact518, Shared02.fact515, Shared02.fact508, Shared02.fact507, Shared02.fact925, Shared02.fact506, Shared02.fact1003, Shared02.fact998, fact617, Shared02.fact522, Shared02.fact521, Shared02.fact942⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1105 : Core.studyRow (TopologyByExample.TwoChainsTopScottSpace) = (fun i ↦ (7993712 : Nat).testBit i.val) :=
  Core.mk_realises 7993712 (dec_false Shared02.fact500) (dec_false Shared02.fact1000) (dec_false Shared02.fact999) (dec_false Shared02.fact1001) (dec_true Shared02.fact997) (dec_true Shared02.fact510) (dec_true Shared02.fact509) (dec_false Shared02.fact501) (dec_true Shared02.fact933) (dec_false Shared02.fact504) (dec_false Shared02.fact503) (dec_true Shared02.fact518) (dec_true Shared02.fact515) (dec_true Shared02.fact508) (dec_true Shared02.fact507) (dec_true Shared02.fact925) (dec_true Shared02.fact506) (dec_false Shared02.fact1003) (dec_false Shared02.fact998) (dec_true fact617) (dec_true Shared02.fact522) (dec_true Shared02.fact521) (dec_true Shared02.fact942)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoChainsTopScottSpace), inferInstance, Shared02.fact499, realises1105⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
