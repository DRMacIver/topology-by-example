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
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpcSequentialFan
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Telophase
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
import TopologyByExample.Theorems.DensePointMetacompact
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
import TopologyByExample.Theorems.ParticularPointTopologies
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := (TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp8 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp10 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp11 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp12 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp14 := (ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp15 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp16 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp18 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp19 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp20 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp22 := (OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp24 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp26 := (ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp29 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp31 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp32 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp33 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp35 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp36 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp39 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp40 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp43 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp44 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp45 := (ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp47 := (ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp48 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp49 := (OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp50 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp51 := (ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp52 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp53 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp54 := (ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp55 := (ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp56 := (ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp57 := (ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp58 := (ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp59 := TopologyByExample.ClosedExtension (ℝ × ℝ)
private noncomputable abbrev sp60 := OnePoint TopologyByExample.SequentialFan
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (ℝ × ℝ)
private noncomputable abbrev sp62 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp63 := (ℝ × ℝ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp64 := (ℝ × ℝ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : T1Space (OnePoint ℚ) :=
  propLogic70 _ _ Shared01.fact252 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
private theorem fact1 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
private theorem fact2 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ Shared03.fact276 Shared02.fact179 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact3 : TopologyByExample.TDSpace (sp22) :=
  propLogic57 _ _ _ fact1 fact2 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact4 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h11 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h12 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact180 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact5 : ¬(T1Space (sp22)) :=
  propLogic44 _ _ _ fact4 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h17 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h18 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic50 _ _ _ Shared02.fact173 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic44 _ _ _ fact6 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic98 _ _ _ Shared01.fact229 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
private theorem fact9 : ¬(T2Space (sp22)) :=
  propLogic46 _ _ _ fact8 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h27 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h28 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact170 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact11 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic44 _ _ _ fact10 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h33 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h34 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic42 _ _ _ _ _ Shared02.fact177 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact13 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic44 _ _ _ fact12 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact14 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h39 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h40 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact178 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact15 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic44 _ _ _ fact14 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact16 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
private theorem fact17 : ¬(AlexandrovDiscrete (OnePoint ℚ)) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic46 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ)) :=
  propLogic12 _ _ _ fact1 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℚ)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic46 _ _ _ fact19 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
private theorem fact22 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic10 _ _ fact16 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
private theorem fact23 : ¬(TopologyByExample.CSpace (OnePoint ℚ)) :=
  propLogic24 _ _ _ fact21 fact22 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (OnePoint ℚ)))
private theorem fact24 : ¬(TopologyByExample.BSpace (OnePoint ℚ)) :=
  propLogic5 _ _ fact23 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint ℚ)))
private theorem fact25 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic46 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact26 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic46 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ Shared01.fact239 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact28 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic99 _ _ _ _ _ _ _ _ _ _ Shared01.fact230 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact29 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic6 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℚ)))
private theorem fact30 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic46 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : CompactSpace (OnePoint ℚ) :=
  propLogic45 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
private theorem fact32 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ Shared03.fact279 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact33 : CompactSpace (sp22) :=
  propLogic57 _ _ _ fact31 fact32 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic46 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic5 _ _ fact28 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
private theorem fact36 : ¬(PrespectralSpace (sp22)) :=
  propLogic46 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h83 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h84 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared03.fact278 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic44 _ _ _ fact37 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic85 _ _ _ _ _ _ _ _ _ _ Shared01.fact239 Shared01.fact255 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact40 : ¬(Finite (OnePoint ℚ)) :=
  propLogic69 _ _ Shared01.fact254 («conditional_rule.one-point-compactification-finite» (X := (ℚ)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ)) :=
  propLogic15 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (OnePoint ℚ)))
private theorem fact42 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic46 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic113 _ _ _ _ Shared01.fact252 Shared01.fact229 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
private theorem fact44 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic10 _ _ fact43 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
private theorem fact45 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic46 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : ¬(Finite (sp22)) :=
  propLogic46 _ _ _ fact40 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact47 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h105 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h106 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact285 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact48 : ¬(Countable (sp22)) :=
  propLogic44 _ _ _ fact47 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact49 : ¬(FirstCountableTopology (sp22)) :=
  propLogic46 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(SecondCountableTopology (sp22)) :=
  propLogic46 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact51 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic100 _ _ _ _ _ _ _ _ _ _ Shared01.fact240 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact52 : ¬(BaireSpace (sp22)) :=
  propLogic46 _ _ _ fact51 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : T0Space (OnePoint ℚ) :=
  propLogic70 _ _ Shared01.fact260 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
private theorem fact54 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ Shared03.fact293 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact55 : T0Space (sp22) :=
  propLogic57 _ _ _ fact53 fact54 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact59 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact57 : TopologyByExample.TDSpace (sp20) :=
  propLogic58 _ _ _ fact1 fact56 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact58 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h130 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h131 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h130
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h131
  have h132 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h130
    let h_uncountable := h131
    exact (inferInstance))
  let : Infinite ℝ := h132
  have _h129 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h130
    let h_uncountable := h131
    let h_infinite := h132
    exact (inferInstance))
  have _h133 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact202 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact59 : ¬(T1Space (sp20)) :=
  propLogic59 _ _ _ fact58 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact60 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h139 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h140 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h139
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h140
  have h141 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h139
    let h_uncountable := h140
    exact (inferInstance))
  let : Infinite ℝ := h141
  have _h138 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h139
    let h_uncountable := h140
    let h_infinite := h141
    exact (inferInstance))
  have _h142 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact58 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact61 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic59 _ _ _ fact60 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact62 : ¬(T2Space (sp20)) :=
  propLogic60 _ _ _ fact8 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact63 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
private theorem fact64 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact41 Shared02.fact193 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact65 : TopologyByExample.DSpace (sp20) :=
  propLogic58 _ _ _ fact63 fact64 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact66 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h156 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h157 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h156
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h157
  have h158 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h156
    let h_uncountable := h157
    exact (inferInstance))
  let : Infinite ℝ := h158
  have _h155 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h156
    let h_uncountable := h157
    let h_infinite := h158
    exact (inferInstance))
  have _h159 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact42 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact67 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic59 _ _ _ fact66 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact68 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h165 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h166 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h165
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h166
  have h167 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h165
    let h_uncountable := h166
    exact (inferInstance))
  let : Infinite ℝ := h167
  have _h164 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h165
    let h_uncountable := h166
    let h_infinite := h167
    exact (inferInstance))
  have _h168 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact69 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic59 _ _ _ fact68 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact70 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic60 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact71 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic60 _ _ _ fact19 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact72 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic60 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact73 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic60 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact74 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic60 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact75 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact49 Shared02.fact188 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact76 : CompactSpace (sp20) :=
  propLogic58 _ _ _ fact31 fact75 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact77 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic60 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact78 : ¬(PrespectralSpace (sp20)) :=
  propLogic60 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact79 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h192 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h193 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h192
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h193
  have h194 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h192
    let h_uncountable := h193
    exact (inferInstance))
  let : Infinite ℝ := h194
  have _h191 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h192
    let h_uncountable := h193
    let h_infinite := h194
    exact (inferInstance))
  have _h195 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared02.fact187 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact80 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic59 _ _ _ fact79 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact81 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic60 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact82 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic60 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact83 : ¬(Finite (sp20)) :=
  propLogic60 _ _ _ fact40 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact84 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h207 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h208 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h207
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h208
  have h209 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h207
    let h_uncountable := h208
    exact (inferInstance))
  let : Infinite ℝ := h209
  have _h206 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h207
    let h_uncountable := h208
    let h_infinite := h209
    exact (inferInstance))
  have _h210 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact55 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact85 : ¬(Countable (sp20)) :=
  propLogic59 _ _ _ fact84 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact86 : ¬(FirstCountableTopology (sp20)) :=
  propLogic60 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact87 : ¬(SecondCountableTopology (sp20)) :=
  propLogic60 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact88 : ¬(BaireSpace (sp20)) :=
  propLogic60 _ _ _ fact51 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact89 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared03.fact61 Shared02.fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact90 : T0Space (sp20) :=
  propLogic58 _ _ _ fact53 fact89 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact91 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared03.fact59 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact92 : TopologyByExample.TDSpace (sp24) :=
  propLogic58 _ _ _ fact1 fact91 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact93 : T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared03.fact40 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact94 : T1Space (sp24) :=
  propLogic58 _ _ _ fact0 fact93 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact95 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h234 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h235 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h234
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h235
  have h236 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h234
    let h_uncountable := h235
    exact (inferInstance))
  let : Infinite ℝ := h236
  have _h233 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h234
    let h_uncountable := h235
    let h_infinite := h236
    exact (inferInstance))
  have _h237 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic63 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact96 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic59 _ _ _ fact95 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact97 : ¬(T2Space (sp24)) :=
  propLogic60 _ _ _ fact8 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact98 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared03.fact41 Shared03.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact99 : TopologyByExample.DSpace (sp24) :=
  propLogic58 _ _ _ fact63 fact98 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact100 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h249 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h250 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h249
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h250
  have h251 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h249
    let h_uncountable := h250
    exact (inferInstance))
  let : Infinite ℝ := h251
  have _h248 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h249
    let h_uncountable := h250
    let h_infinite := h251
    exact (inferInstance))
  have _h252 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact42 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic59 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact102 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h258 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h259 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h258
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h259
  have h260 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h258
    let h_uncountable := h259
    exact (inferInstance))
  let : Infinite ℝ := h260
  have _h257 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h258
    let h_uncountable := h259
    let h_infinite := h260
    exact (inferInstance))
  have _h261 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact103 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic59 _ _ _ fact102 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact104 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic60 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact105 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic60 _ _ _ fact19 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact106 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic60 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact107 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic60 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact108 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic60 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact109 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared03.fact49 Shared03.fact25 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact110 : CompactSpace (sp24) :=
  propLogic58 _ _ _ fact31 fact109 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact111 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic60 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact112 : ¬(PrespectralSpace (sp24)) :=
  propLogic60 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact113 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h285 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h286 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h285
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h286
  have h287 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h285
    let h_uncountable := h286
    exact (inferInstance))
  let : Infinite ℝ := h287
  have _h284 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h285
    let h_uncountable := h286
    let h_infinite := h287
    exact (inferInstance))
  have _h288 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact114 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic59 _ _ _ fact113 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact115 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic60 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact116 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic60 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact117 : ¬(Finite (sp24)) :=
  propLogic60 _ _ _ fact40 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact118 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h300 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h301 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h300
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h301
  have h302 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h300
    let h_uncountable := h301
    exact (inferInstance))
  let : Infinite ℝ := h302
  have _h299 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h300
    let h_uncountable := h301
    let h_infinite := h302
    exact (inferInstance))
  have _h303 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact119 : ¬(Countable (sp24)) :=
  propLogic59 _ _ _ fact118 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact120 : ¬(FirstCountableTopology (sp24)) :=
  propLogic60 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact121 : ¬(SecondCountableTopology (sp24)) :=
  propLogic60 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact122 : ¬(BaireSpace (sp24)) :=
  propLogic60 _ _ _ fact51 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact123 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared03.fact61 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact124 : T0Space (sp24) :=
  propLogic58 _ _ _ fact53 fact123 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact125 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic60 _ _ _ Shared03.fact265 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact126 : ¬(T1Space (sp15)) :=
  propLogic60 _ _ _ Shared03.fact266 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact127 : ¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h322 : Nonempty (OnePoint ℚ) := inferInstance
  have _h323 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic63 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic59 _ _ _ fact127 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact129 : ¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h328 : Nonempty (OnePoint ℚ) := inferInstance
  have _h329 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact130 : ¬(T2Space (sp15)) :=
  propLogic59 _ _ _ fact129 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact131 : TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ fact63 Shared03.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact132 : TopologyByExample.DSpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact260 fact131 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact133 : TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ fact27 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact134 : TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact135 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact259 fact134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact136 : TopologyByExample.SoberSpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact258 fact133 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact137 : ¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h346 : Nonempty (OnePoint ℚ) := inferInstance
  have _h347 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact138 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic59 _ _ _ fact137 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact139 : ¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h352 : Nonempty (OnePoint ℚ) := inferInstance
  have _h353 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic79 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic59 _ _ _ fact139 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact141 : ¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h358 : Nonempty (OnePoint ℚ) := inferInstance
  have _h359 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact142 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic59 _ _ _ fact141 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact143 : ¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h364 : Nonempty (OnePoint ℚ) := inferInstance
  have _h365 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic59 _ _ _ fact143 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact145 : ¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h370 : Nonempty (OnePoint ℚ) := inferInstance
  have _h371 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ fact29 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact146 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic59 _ _ _ fact145 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact147 : CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ fact31 Shared03.fact25 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact148 : CompactSpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact252 fact147 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact149 : ¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h380 : Nonempty (OnePoint ℚ) := inferInstance
  have _h381 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic56 _ _ _ fact28 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact150 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic59 _ _ _ fact149 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact151 : ¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h386 : Nonempty (OnePoint ℚ) := inferInstance
  have _h387 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ fact35 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact152 : ¬(PrespectralSpace (sp15)) :=
  propLogic59 _ _ _ fact151 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact153 : ¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h392 : Nonempty (OnePoint ℚ) := inferInstance
  have _h393 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact154 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic59 _ _ _ fact153 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact155 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h398 : Nonempty (OnePoint ℚ) := inferInstance
  have _h399 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact156 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic59 _ _ _ fact155 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact157 : ¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h404 : Nonempty (OnePoint ℚ) := inferInstance
  have _h405 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact158 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic59 _ _ _ fact157 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact159 : ¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h410 : Nonempty (OnePoint ℚ) := inferInstance
  have _h411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact160 : ¬(Finite (sp15)) :=
  propLogic59 _ _ _ fact159 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact161 : ¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h416 : Nonempty (OnePoint ℚ) := inferInstance
  have _h417 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact162 : ¬(Countable (sp15)) :=
  propLogic59 _ _ _ fact161 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact163 : ¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h422 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ fact16 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact164 : ¬(FirstCountableTopology (sp15)) :=
  propLogic59 _ _ _ fact163 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact165 : ¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h427 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ fact22 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact166 : ¬(SecondCountableTopology (sp15)) :=
  propLogic59 _ _ _ fact165 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : ¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h432 : Nonempty (OnePoint ℚ) := inferInstance
  have _h433 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ fact51 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact168 : ¬(BaireSpace (sp15)) :=
  propLogic59 _ _ _ fact167 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : T0Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ fact53 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact170 : T0Space (sp15) :=
  propLogic58 _ _ _ Shared03.fact257 fact169 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic102 _ _ Shared00.fact252 Shared00.fact252 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact172 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared03.fact240 Shared01.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact173 : TopologyByExample.TDSpace (sp14) :=
  propLogic58 _ _ _ fact171 fact172 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact174 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h448 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h449 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic46 _ _ _ Shared03.fact241 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact175 : ¬(T1Space (sp14)) :=
  propLogic59 _ _ _ fact174 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact176 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h454 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h455 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic50 _ _ _ Shared01.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact177 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic59 _ _ _ fact176 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact178 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h460 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h461 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ Shared01.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact179 : ¬(T2Space (sp14)) :=
  propLogic59 _ _ _ fact178 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact180 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic102 _ _ Shared00.fact255 Shared00.fact255 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact181 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared03.fact227 Shared01.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact182 : TopologyByExample.DSpace (sp14) :=
  propLogic58 _ _ _ fact180 fact181 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact183 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h472 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h473 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic42 _ _ _ _ _ Shared01.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact184 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic59 _ _ _ fact183 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact185 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h478 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h479 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ Shared01.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact186 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic59 _ _ _ fact185 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact187 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h484 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h485 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic103 _ _ Shared00.fact242 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
private theorem fact188 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact189 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h490 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h491 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic114 _ _ _ Shared00.fact260 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
private theorem fact190 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact191 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h496 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h497 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic103 _ _ Shared00.fact249 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
private theorem fact192 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact193 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h502 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h503 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic103 _ _ Shared00.fact253 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
private theorem fact194 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact195 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic4 _ _ Shared00.fact258 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
private theorem fact196 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic102 _ _ fact195 fact195 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact197 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared03.fact225 Shared01.fact10 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact198 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic58 _ _ _ fact196 fact197 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact199 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h516 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h517 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic103 _ _ Shared00.fact245 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact200 : ¬(CompactSpace (sp14)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact201 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic102 _ _ Shared00.fact258 Shared00.fact258 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact202 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared03.fact224 Shared01.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact203 : LocallyCompactSpace (sp14) :=
  propLogic58 _ _ _ fact201 fact202 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact204 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h528 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h529 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic103 _ _ Shared00.fact248 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
private theorem fact205 : ¬(PrespectralSpace (sp14)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact206 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h534 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h535 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic47 _ _ _ _ _ Shared03.fact220 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact207 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic59 _ _ _ fact206 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact208 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h540 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h541 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic103 _ _ Shared00.fact259 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
private theorem fact209 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact210 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h546 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h547 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic103 _ _ Shared00.fact247 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact211 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact212 : ¬(Finite (ℝ × ℝ)) :=
  have _h552 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h553 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic103 _ _ Shared00.fact257 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
private theorem fact213 : ¬(Finite (sp14)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact214 : ¬(Countable (ℝ × ℝ)) :=
  have _h558 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h559 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic103 _ _ Shared00.fact254 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact215 : ¬(Countable (sp14)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact216 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h564 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ Shared01.fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact217 : ¬(FirstCountableTopology (sp14)) :=
  propLogic59 _ _ _ fact216 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact218 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h569 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ Shared01.fact19 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact219 : ¬(SecondCountableTopology (sp14)) :=
  propLogic59 _ _ _ fact218 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact220 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h574 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h575 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic49 _ _ _ _ _ _ _ Shared01.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact221 : ¬(BaireSpace (sp14)) :=
  propLogic59 _ _ _ fact220 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact222 : T0Space (ℝ × ℝ) :=
  propLogic102 _ _ Shared00.fact262 Shared00.fact262 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact223 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared03.fact239 Shared01.fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact224 : T0Space (sp14) :=
  propLogic58 _ _ _ fact222 fact223 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact225 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact116 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact226 : ¬(T1Space (sp54)) :=
  propLogic44 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact227 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact112 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact228 : ¬(T2Space (sp54)) :=
  propLogic44 _ _ _ Shared02.fact119 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact229 : TopologyByExample.DSpace (sp54) :=
  propLogic57 _ _ _ fact180 Shared02.fact109 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact230 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact111 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact231 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact115 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact232 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic44 _ _ _ Shared02.fact98 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic46 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact234 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact102 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact235 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact101 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact236 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact106 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact237 : ¬(CompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact105 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact238 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact107 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact239 : ¬(PrespectralSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact108 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact240 : T2Space (ℝ × ℝ) :=
  propLogic102 _ _ Shared00.fact235 Shared00.fact235 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact241 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact240 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
private theorem fact242 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact241 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
private theorem fact243 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic57 _ _ _ fact242 Shared02.fact104 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact244 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact113 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact121 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact246 : ¬(Finite (sp54)) :=
  propLogic44 _ _ _ Shared02.fact110 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact247 : ¬(Countable (sp54)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact248 : ¬(FirstCountableTopology (sp54)) :=
  propLogic44 _ _ _ Shared02.fact97 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact249 : ¬(SecondCountableTopology (sp54)) :=
  propLogic44 _ _ _ Shared02.fact100 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact250 : ¬(BaireSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact103 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact251 : T0Space (sp54) :=
  propLogic57 _ _ _ fact222 Shared02.fact117 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact252 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ fact171 fact1 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact253 : T1Space (ℝ × ℝ) :=
  propLogic102 _ _ Shared00.fact236 Shared00.fact236 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact254 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ fact253 fact0 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact255 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ fact241 fact39 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact256 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact8 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact257 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ fact180 fact63 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact258 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic102 _ _ Shared00.fact261 Shared00.fact261 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact259 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (ℝ × ℝ)))
private theorem fact260 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic89 _ _ _ _ _ _ _ _ _ _ Shared01.fact239 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact261 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ fact259 fact260 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact262 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ fact258 fact27 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact263 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact264 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact19 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact265 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact266 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact267 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact268 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact269 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact270 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact271 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic84 _ _ _ _ _ _ _ _ _ _ Shared01.fact239 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact272 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ fact242 fact271 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact274 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact275 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact40 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact276 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact277 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact278 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact279 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact51 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact280 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ fact222 fact53 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact281 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic43 _ _ fact225 («conditional_rule.open-extension-t-d» (X := (sp54)))
private theorem fact282 : ¬(T1Space (sp23)) :=
  have h701 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h701
  have h702 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h702
  have h700 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h700
  have _h699 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact283 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have h707 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h707
  have h708 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h708
  have h706 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h706
  have _h705 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact284 : ¬(T2Space (sp23)) :=
  have h713 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h713
  have h714 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h714
  have h712 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h712
  have _h711 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact285 : TopologyByExample.DSpace (sp23) :=
  propLogic40 _ _ fact229 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact286 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic43 _ _ fact230 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact287 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic43 _ _ fact231 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact288 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic43 _ _ fact232 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact289 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic43 _ _ fact233 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact290 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic43 _ _ fact234 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact291 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic43 _ _ fact235 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact292 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic43 _ _ fact236 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact293 : CompactSpace (sp23) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact294 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic43 _ _ fact238 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact295 : ¬(PrespectralSpace (sp23)) :=
  propLogic43 _ _ fact239 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact296 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic40 _ _ fact243 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact297 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic43 _ _ fact244 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact298 : ¬(ZeroDimensionalSpace (sp23)) :=
  have h745 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h745
  have h746 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h746
  have h744 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h744
  have _h743 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact299 : ¬(Finite (sp23)) :=
  propLogic43 _ _ fact246 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact300 : ¬(Countable (sp23)) :=
  propLogic43 _ _ fact247 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact301 : ¬(FirstCountableTopology (sp23)) :=
  propLogic43 _ _ fact248 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact302 : ¬(SecondCountableTopology (sp23)) :=
  propLogic43 _ _ fact249 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact303 : ¬(BaireSpace (sp23)) :=
  propLogic43 _ _ fact250 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact304 : T0Space (sp23) :=
  propLogic40 _ _ fact251 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact305 : TopologyByExample.TDSpace (sp62) :=
  propLogic57 _ _ _ fact1 Shared03.fact59 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact306 : T1Space (sp62) :=
  propLogic57 _ _ _ fact0 Shared03.fact40 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact307 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic44 _ _ _ Shared03.fact58 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact308 : ¬(T2Space (sp62)) :=
  propLogic44 _ _ _ Shared03.fact62 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact309 : TopologyByExample.DSpace (sp62) :=
  propLogic57 _ _ _ fact63 Shared03.fact41 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact310 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic44 _ _ _ Shared03.fact42 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact311 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic44 _ _ _ Shared03.fact43 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact312 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic44 _ _ _ Shared03.fact39 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact313 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic44 _ _ _ Shared03.fact60 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact314 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic44 _ _ _ Shared03.fact45 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact315 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic44 _ _ _ Shared03.fact44 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact316 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic46 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact317 : CompactSpace (sp62) :=
  propLogic57 _ _ _ fact31 Shared03.fact49 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact318 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic46 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact319 : ¬(PrespectralSpace (sp62)) :=
  propLogic46 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact320 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic57 _ _ _ fact271 Shared03.fact48 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact321 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic46 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic44 _ _ _ Shared03.fact64 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact323 : ¬(Finite (sp62)) :=
  propLogic44 _ _ _ Shared03.fact57 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact324 : ¬(Countable (sp62)) :=
  propLogic44 _ _ _ Shared03.fact55 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact325 : ¬(FirstCountableTopology (sp62)) :=
  propLogic44 _ _ _ Shared03.fact38 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact326 : ¬(SecondCountableTopology (sp62)) :=
  propLogic44 _ _ _ Shared03.fact56 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact327 : ¬(BaireSpace (sp62)) :=
  propLogic46 _ _ _ fact51 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact328 : T0Space (sp62) :=
  propLogic57 _ _ _ fact53 Shared03.fact61 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact329 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic46 _ _ _ Shared03.fact265 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact330 : ¬(T1Space (sp53)) :=
  propLogic46 _ _ _ Shared03.fact266 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact331 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic46 _ _ _ Shared03.fact262 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact332 : ¬(T2Space (sp53)) :=
  propLogic44 _ _ _ fact8 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact333 : TopologyByExample.DSpace (sp53) :=
  propLogic57 _ _ _ Shared03.fact260 fact63 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact334 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic57 _ _ _ Shared03.fact259 fact260 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact335 : TopologyByExample.SoberSpace (sp53) :=
  propLogic57 _ _ _ Shared03.fact258 fact27 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact336 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic44 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact337 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic44 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact338 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic44 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact339 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic44 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact340 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic44 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact341 : CompactSpace (sp53) :=
  propLogic57 _ _ _ Shared03.fact252 fact31 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact342 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic44 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact343 : ¬(PrespectralSpace (sp53)) :=
  propLogic44 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact344 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic57 _ _ _ Shared03.fact251 fact271 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact345 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic44 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact346 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic44 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact347 : ¬(Finite (sp53)) :=
  propLogic44 _ _ _ fact40 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact348 : ¬(Countable (sp53)) :=
  propLogic46 _ _ _ Shared03.fact256 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact349 : ¬(FirstCountableTopology (sp53)) :=
  propLogic44 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact350 : ¬(SecondCountableTopology (sp53)) :=
  propLogic44 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact351 : ¬(BaireSpace (sp53)) :=
  propLogic44 _ _ _ fact51 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact352 : T0Space (sp53) :=
  propLogic57 _ _ _ Shared03.fact257 fact53 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact353 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h858 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h859 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact354 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic59 _ _ _ fact353 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact355 : ¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h864 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h865 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared02.fact180 («conditional_rule.product-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact356 : ¬(T1Space (sp26)) :=
  propLogic59 _ _ _ fact355 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact357 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h870 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h871 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact173 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact358 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic59 _ _ _ fact357 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact359 : ¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h876 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h877 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared02.fact181 («conditional_rule.product-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact360 : ¬(T2Space (sp26)) :=
  propLogic59 _ _ _ fact359 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact361 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h882 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h883 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared02.fact170 («conditional_rule.product-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact362 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic59 _ _ _ fact361 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact363 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h888 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h889 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared02.fact177 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact364 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic59 _ _ _ fact363 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact365 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h894 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h895 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared02.fact178 («conditional_rule.product-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact366 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic59 _ _ _ fact365 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact367 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact368 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact369 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact370 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact371 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared02.fact168 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact372 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic58 _ _ _ fact196 fact371 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact373 : ¬(CompactSpace (sp26)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact374 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared02.fact167 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact375 : LocallyCompactSpace (sp26) :=
  propLogic58 _ _ _ fact201 fact374 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact376 : ¬(PrespectralSpace (sp26)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact377 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared02.fact163 Shared03.fact250 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact378 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact379 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic58 _ _ _ fact242 fact378 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact380 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact381 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact382 : ¬(Finite (sp26)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact383 : ¬(Countable (sp26)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact384 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h934 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared03.fact245 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact385 : ¬(FirstCountableTopology (sp26)) :=
  propLogic59 _ _ _ fact384 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact386 : ¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h939 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared03.fact264 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact387 : ¬(SecondCountableTopology (sp26)) :=
  propLogic59 _ _ _ fact386 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact388 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h944 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h945 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared02.fact161 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact389 : ¬(BaireSpace (sp26)) :=
  propLogic59 _ _ _ fact388 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact390 : T0Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared02.fact176 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact391 : T0Space (sp26) :=
  propLogic58 _ _ _ fact222 fact390 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact392 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact59 Shared02.fact179 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact393 : TopologyByExample.TDSpace (sp36) :=
  propLogic58 _ _ _ fact171 fact392 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact394 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have h959 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h960 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h959
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h960
  have h961 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h959
    let h_uncountable := h960
    exact (inferInstance))
  let : Infinite ℝ := h961
  have _h958 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h959
    let h_uncountable := h960
    let h_infinite := h961
    exact (inferInstance))
  have _h962 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact180 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact395 : ¬(T1Space (sp36)) :=
  propLogic59 _ _ _ fact394 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have h968 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h969 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h968
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h969
  have h970 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h968
    let h_uncountable := h969
    exact (inferInstance))
  let : Infinite ℝ := h970
  have _h967 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h968
    let h_uncountable := h969
    let h_infinite := h970
    exact (inferInstance))
  have _h971 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact58 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact397 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic59 _ _ _ fact396 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact398 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have h977 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h978 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h977
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h978
  have h979 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h977
    let h_uncountable := h978
    exact (inferInstance))
  let : Infinite ℝ := h979
  have _h976 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h977
    let h_uncountable := h978
    let h_infinite := h979
    exact (inferInstance))
  have _h980 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact62 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact399 : ¬(T2Space (sp36)) :=
  propLogic59 _ _ _ fact398 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have h986 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h987 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h986
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h987
  have h988 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h986
    let h_uncountable := h987
    exact (inferInstance))
  let : Infinite ℝ := h988
  have _h985 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h986
    let h_uncountable := h987
    let h_infinite := h988
    exact (inferInstance))
  have _h989 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact170 («conditional_rule.product-d-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact401 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic59 _ _ _ fact400 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact402 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have h995 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h996 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h995
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h996
  have h997 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h995
    let h_uncountable := h996
    exact (inferInstance))
  let : Infinite ℝ := h997
  have _h994 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h995
    let h_uncountable := h996
    let h_infinite := h997
    exact (inferInstance))
  have _h998 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact42 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact403 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic59 _ _ _ fact402 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact404 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have h1004 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1005 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1004
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1005
  have h1006 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1004
    let h_uncountable := h1005
    exact (inferInstance))
  let : Infinite ℝ := h1006
  have _h1003 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1004
    let h_uncountable := h1005
    let h_infinite := h1006
    exact (inferInstance))
  have _h1007 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact405 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic59 _ _ _ fact404 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact410 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact52 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact411 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic58 _ _ _ fact196 fact410 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact412 : ¬(CompactSpace (sp36)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact413 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact51 Shared02.fact167 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact414 : LocallyCompactSpace (sp36) :=
  propLogic58 _ _ _ fact201 fact413 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(PrespectralSpace (sp36)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact47 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact417 : TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic4 _ _ fact416 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic58 _ _ _ fact242 fact417 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(Finite (sp36)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(Countable (sp36)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1046 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared03.fact38 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact424 : ¬(FirstCountableTopology (sp36)) :=
  propLogic59 _ _ _ fact423 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact425 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1051 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared03.fact56 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact426 : ¬(SecondCountableTopology (sp36)) :=
  propLogic59 _ _ _ fact425 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact427 : ¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have h1057 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1058 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1057
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1058
  have h1059 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1057
    let h_uncountable := h1058
    exact (inferInstance))
  let : Infinite ℝ := h1059
  have _h1056 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1057
    let h_uncountable := h1058
    let h_infinite := h1059
    exact (inferInstance))
  have _h1060 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic62 _ _ _ _ _ _ _ Shared02.fact161 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact428 : ¬(BaireSpace (sp36)) :=
  propLogic59 _ _ _ fact427 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact429 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact61 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact430 : T0Space (sp36) :=
  propLogic58 _ _ _ fact222 fact429 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact431 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1070 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1070
  have _h1069 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1070
    exact (inferInstance))
  have _h1071 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact432 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic59 _ _ _ fact431 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact433 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1077 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1077
  have _h1076 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1077
    exact (inferInstance))
  have _h1078 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact266 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact434 : ¬(T1Space (sp35)) :=
  propLogic59 _ _ _ fact433 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact435 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1084 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1084
  have _h1083 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1084
    exact (inferInstance))
  have _h1085 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact113 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact436 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic59 _ _ _ fact435 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact437 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1091 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1091
  have _h1090 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1091
    exact (inferInstance))
  have _h1092 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact438 : ¬(T2Space (sp35)) :=
  propLogic59 _ _ _ fact437 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact439 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared01.fact86 Shared03.fact260 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact440 : TopologyByExample.DSpace (sp35) :=
  propLogic58 _ _ _ fact180 fact439 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact441 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1102 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1102
  have _h1101 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1102
    exact (inferInstance))
  have _h1103 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact442 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic59 _ _ _ fact441 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact443 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1109 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1109
  have _h1108 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1109
    exact (inferInstance))
  have _h1110 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact444 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic59 _ _ _ fact443 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact445 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact446 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact447 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact448 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact449 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared01.fact105 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact450 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic58 _ _ _ fact196 fact449 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact451 : ¬(CompactSpace (sp35)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact452 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared01.fact104 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact453 : LocallyCompactSpace (sp35) :=
  propLogic58 _ _ _ fact201 fact452 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact454 : ¬(PrespectralSpace (sp35)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact455 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared01.fact95 Shared03.fact250 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact456 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact455 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact457 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic58 _ _ _ fact242 fact456 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact458 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact459 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact460 : ¬(Finite (sp35)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact461 : ¬(Countable (sp35)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact462 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1150 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1150
  have _h1149 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1150
    exact (inferInstance))
  propLogic48 _ _ Shared03.fact245 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact463 : ¬(FirstCountableTopology (sp35)) :=
  propLogic59 _ _ _ fact462 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact464 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1156 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1156
  have _h1155 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1156
    exact (inferInstance))
  propLogic48 _ _ Shared03.fact264 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact465 : ¬(SecondCountableTopology (sp35)) :=
  propLogic59 _ _ _ fact464 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact466 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1162 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1162
  have _h1161 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1162
    exact (inferInstance))
  have _h1163 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact467 : ¬(BaireSpace (sp35)) :=
  propLogic59 _ _ _ fact466 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact468 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared01.fact116 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact469 : T0Space (sp35) :=
  propLogic58 _ _ _ fact222 fact468 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact470 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ Shared01.fact21 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact471 : TopologyByExample.TDSpace (sp16) :=
  propLogic57 _ _ _ fact171 fact470 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact472 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1176 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact473 : ¬(T1Space (sp16)) :=
  propLogic44 _ _ _ fact472 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact474 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1181 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact475 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic44 _ _ _ fact474 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact476 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1186 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact477 : ¬(T2Space (sp16)) :=
  propLogic44 _ _ _ fact476 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact478 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ Shared01.fact13 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact479 : TopologyByExample.DSpace (sp16) :=
  propLogic57 _ _ _ fact180 fact478 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact480 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic43 _ _ Shared01.fact15 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact481 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic44 _ _ _ fact480 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact482 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic43 _ _ Shared01.fact20 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact483 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic44 _ _ _ fact482 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact484 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic43 _ _ Shared01.fact1 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact485 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic44 _ _ _ fact484 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact486 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic43 _ _ Shared01.fact18 («conditional_rule.open-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact487 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic44 _ _ _ fact486 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact488 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic43 _ _ Shared01.fact3 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact489 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic44 _ _ _ fact488 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact490 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic43 _ _ Shared01.fact2 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact491 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic44 _ _ _ fact490 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact492 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ Shared01.fact10 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact493 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic57 _ _ _ fact196 fact492 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact494 : ¬(CompactSpace (sp16)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact495 : LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ Shared01.fact9 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact496 : LocallyCompactSpace (sp16) :=
  propLogic57 _ _ _ fact201 fact495 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact497 : ¬(PrespectralSpace (sp16)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact498 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ Shared01.fact6 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact499 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic57 _ _ _ fact242 fact498 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact500 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact501 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1237 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact502 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic44 _ _ _ fact501 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact503 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic43 _ _ Shared01.fact14 («conditional_rule.open-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact504 : ¬(Finite (sp16)) :=
  propLogic44 _ _ _ fact503 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact505 : ¬(Countable (sp16)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact506 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic43 _ _ Shared01.fact0 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact507 : ¬(FirstCountableTopology (sp16)) :=
  propLogic44 _ _ _ fact506 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact508 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic43 _ _ Shared01.fact19 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact509 : ¬(SecondCountableTopology (sp16)) :=
  propLogic44 _ _ _ fact508 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact510 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic43 _ _ Shared01.fact4 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact511 : ¬(BaireSpace (sp16)) :=
  propLogic44 _ _ _ fact510 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact512 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ Shared01.fact22 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact513 : T0Space (sp16) :=
  propLogic57 _ _ _ fact222 fact512 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact514 : TopologyByExample.TDSpace (sp47) :=
  propLogic57 _ _ _ fact171 Shared01.fact21 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact515 : T1Space (sp47) :=
  propLogic57 _ _ _ fact253 Shared01.fact12 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic44 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact517 : ¬(T2Space (sp47)) :=
  propLogic44 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact518 : TopologyByExample.DSpace (sp47) :=
  propLogic57 _ _ _ fact180 Shared01.fact13 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact519 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic44 _ _ _ Shared01.fact15 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact520 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic44 _ _ _ Shared01.fact20 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact521 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic44 _ _ _ Shared01.fact1 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact522 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic44 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact523 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic44 _ _ _ Shared01.fact3 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact524 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic44 _ _ _ Shared01.fact2 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact525 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic57 _ _ _ fact196 Shared01.fact10 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact526 : ¬(CompactSpace (sp47)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact527 : LocallyCompactSpace (sp47) :=
  propLogic57 _ _ _ fact201 Shared01.fact9 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact528 : ¬(PrespectralSpace (sp47)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact529 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic57 _ _ _ fact242 Shared01.fact6 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact530 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact531 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic44 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact532 : ¬(Finite (sp47)) :=
  propLogic44 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact533 : ¬(Countable (sp47)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact534 : ¬(FirstCountableTopology (sp47)) :=
  propLogic44 _ _ _ Shared01.fact0 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact535 : ¬(SecondCountableTopology (sp47)) :=
  propLogic44 _ _ _ Shared01.fact19 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact536 : ¬(BaireSpace (sp47)) :=
  propLogic44 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact537 : T0Space (sp47) :=
  propLogic57 _ _ _ fact222 Shared01.fact22 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact538 : TopologyByExample.TDSpace (sp17) :=
  propLogic40 _ _ fact514 («conditional_rule.open-extension-t-d» (X := (sp47)))
private theorem fact539 : ¬(T1Space (sp17)) :=
  have h1315 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1315
  have h1316 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1316
  have h1314 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h1314
  have _h1313 : Nonempty (sp47) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact540 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have h1321 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1321
  have h1322 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1322
  have h1320 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h1320
  have _h1319 : Nonempty (sp47) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact541 : ¬(T2Space (sp17)) :=
  have h1327 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1327
  have h1328 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1328
  have h1326 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h1326
  have _h1325 : Nonempty (sp47) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact542 : TopologyByExample.DSpace (sp17) :=
  propLogic40 _ _ fact518 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact543 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic43 _ _ fact519 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact544 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic43 _ _ fact520 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact545 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic43 _ _ fact521 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact546 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic43 _ _ fact522 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact547 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic43 _ _ fact523 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact548 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic43 _ _ fact524 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact549 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic40 _ _ fact525 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact550 : CompactSpace (sp17) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact551 : LocallyCompactSpace (sp17) :=
  propLogic40 _ _ fact527 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact552 : ¬(PrespectralSpace (sp17)) :=
  propLogic43 _ _ fact528 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact553 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic40 _ _ fact529 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact554 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic43 _ _ fact530 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact555 : ¬(ZeroDimensionalSpace (sp17)) :=
  have h1359 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1359
  have h1360 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1360
  have h1358 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h1358
  have _h1357 : Nonempty (sp47) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact556 : ¬(Finite (sp17)) :=
  propLogic43 _ _ fact532 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact557 : ¬(Countable (sp17)) :=
  propLogic43 _ _ fact533 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact558 : ¬(FirstCountableTopology (sp17)) :=
  propLogic43 _ _ fact534 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact559 : ¬(SecondCountableTopology (sp17)) :=
  propLogic43 _ _ fact535 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact560 : ¬(BaireSpace (sp17)) :=
  propLogic43 _ _ fact536 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact561 : T0Space (sp17) :=
  propLogic40 _ _ fact537 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact562 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ Shared02.fact263 Shared02.fact179 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact563 : TopologyByExample.TDSpace (sp18) :=
  propLogic57 _ _ _ fact1 fact562 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact564 : ¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1380 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1381 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact180 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact565 : ¬(T1Space (sp18)) :=
  propLogic44 _ _ _ fact564 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact566 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1386 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1387 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic50 _ _ _ Shared02.fact173 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact567 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic44 _ _ _ fact566 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact568 : ¬(T2Space (sp18)) :=
  propLogic46 _ _ _ fact8 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact569 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1394 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1395 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact170 («conditional_rule.product-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact570 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic44 _ _ _ fact569 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact571 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1400 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1401 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic42 _ _ _ _ _ Shared02.fact177 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact572 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic44 _ _ _ fact571 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact573 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1406 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1407 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact178 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact574 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic44 _ _ _ fact573 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact575 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic46 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact576 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic46 _ _ _ fact19 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact577 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic46 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact578 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic46 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact579 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic46 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact580 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ Shared02.fact269 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact581 : CompactSpace (sp18) :=
  propLogic57 _ _ _ fact31 fact580 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact582 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic46 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact583 : ¬(PrespectralSpace (sp18)) :=
  propLogic46 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact584 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1430 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1431 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared02.fact268 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact585 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic44 _ _ _ fact584 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact586 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic46 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact587 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic46 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact588 : ¬(Finite (sp18)) :=
  propLogic46 _ _ _ fact40 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact589 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ Shared02.fact274 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact590 : Countable (sp18) :=
  propLogic57 _ _ _ fact21 fact589 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact591 : ¬(FirstCountableTopology (sp18)) :=
  propLogic46 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact592 : ¬(SecondCountableTopology (sp18)) :=
  propLogic46 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact593 : ¬(BaireSpace (sp18)) :=
  propLogic46 _ _ _ fact51 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact594 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ Shared02.fact281 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact595 : T0Space (sp18) :=
  propLogic57 _ _ _ fact53 fact594 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact596 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared01.fact114 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact597 : TopologyByExample.TDSpace (sp19) :=
  propLogic58 _ _ _ fact1 fact596 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact598 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1461 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1461
  have _h1460 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1461
    exact (inferInstance))
  have _h1462 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact202 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact599 : ¬(T1Space (sp19)) :=
  propLogic59 _ _ _ fact598 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact600 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1468 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1468
  have _h1467 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1468
    exact (inferInstance))
  have _h1469 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact113 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact601 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic59 _ _ _ fact600 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact602 : ¬(T2Space (sp19)) :=
  propLogic60 _ _ _ fact8 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact603 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared01.fact86 Shared02.fact193 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact604 : TopologyByExample.DSpace (sp19) :=
  propLogic58 _ _ _ fact63 fact603 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact605 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1481 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1481
  have _h1480 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1481
    exact (inferInstance))
  have _h1482 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact606 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic59 _ _ _ fact605 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact607 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1488 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1488
  have _h1487 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1488
    exact (inferInstance))
  have _h1489 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact608 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic59 _ _ _ fact607 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact609 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic60 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact610 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic60 _ _ _ fact19 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact611 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic60 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact612 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic60 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact613 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic60 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact614 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared01.fact97 Shared02.fact188 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact615 : CompactSpace (sp19) :=
  propLogic58 _ _ _ fact31 fact614 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact616 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic60 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact617 : ¬(PrespectralSpace (sp19)) :=
  propLogic60 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact618 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1513 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1513
  have _h1512 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1513
    exact (inferInstance))
  have _h1514 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared02.fact187 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact619 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic59 _ _ _ fact618 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact620 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic60 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact621 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic60 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact622 : ¬(Finite (sp19)) :=
  propLogic60 _ _ _ fact40 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact623 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared01.fact91 Shared02.fact192 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact624 : Countable (sp19) :=
  propLogic58 _ _ _ fact21 fact623 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact625 : ¬(FirstCountableTopology (sp19)) :=
  propLogic60 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact626 : ¬(SecondCountableTopology (sp19)) :=
  propLogic60 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact627 : ¬(BaireSpace (sp19)) :=
  propLogic60 _ _ _ fact51 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact628 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared01.fact116 Shared02.fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact629 : T0Space (sp19) :=
  propLogic58 _ _ _ fact53 fact628 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact630 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact263 Shared01.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact631 : TopologyByExample.TDSpace (sp10) :=
  propLogic57 _ _ _ fact1 fact630 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact632 : T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact259 Shared01.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact633 : T1Space (sp10) :=
  propLogic57 _ _ _ fact0 fact632 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact634 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1547 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1548 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic50 _ _ _ Shared01.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact635 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic44 _ _ _ fact634 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact636 : ¬(T2Space (sp10)) :=
  propLogic46 _ _ _ fact8 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact637 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact275 Shared01.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact638 : TopologyByExample.DSpace (sp10) :=
  propLogic57 _ _ _ fact63 fact637 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact639 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1559 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1560 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic42 _ _ _ _ _ Shared01.fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact640 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic44 _ _ _ fact639 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact641 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1565 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1566 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic44 _ _ _ Shared01.fact20 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact642 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic44 _ _ _ fact641 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact643 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic46 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact644 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic46 _ _ _ fact19 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic46 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic46 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact647 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic46 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact648 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact269 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact649 : CompactSpace (sp10) :=
  propLogic57 _ _ _ fact31 fact648 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact650 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic46 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact651 : ¬(PrespectralSpace (sp10)) :=
  propLogic46 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact652 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1589 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1590 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic47 _ _ _ _ _ Shared02.fact268 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact653 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic44 _ _ _ fact652 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact654 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic46 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact655 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic46 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact656 : ¬(Finite (sp10)) :=
  propLogic46 _ _ _ fact40 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact657 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact274 Shared01.fact11 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact658 : Countable (sp10) :=
  propLogic57 _ _ _ fact21 fact657 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact659 : ¬(FirstCountableTopology (sp10)) :=
  propLogic46 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact660 : ¬(SecondCountableTopology (sp10)) :=
  propLogic46 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact661 : ¬(BaireSpace (sp10)) :=
  propLogic46 _ _ _ fact51 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact662 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ Shared02.fact281 Shared01.fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact663 : T0Space (sp10) :=
  propLogic57 _ _ _ fact53 fact662 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact664 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic60 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact665 : ¬(T1Space (sp11)) :=
  propLogic60 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic60 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact667 : ¬(T2Space (sp11)) :=
  propLogic60 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact668 : TopologyByExample.DSpace (sp44) :=
  propLogic1 _ _ _ fact63 Shared02.fact193 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact669 : TopologyByExample.DSpace (sp11) :=
  propLogic58 _ _ _ Shared03.fact175 fact668 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact670 : TopologyByExample.SoberSpace (sp44) :=
  propLogic1 _ _ _ fact27 Shared02.fact199 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact671 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic0 _ _ fact670 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp44)))
private theorem fact672 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic58 _ _ _ Shared03.fact177 fact671 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact673 : TopologyByExample.SoberSpace (sp11) :=
  propLogic58 _ _ _ Shared03.fact176 fact670 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact674 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic60 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact675 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h1637 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1638 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ fact19 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact676 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic59 _ _ _ fact675 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact677 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h1643 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1644 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ fact24 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic59 _ _ _ fact677 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h1649 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1650 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ fact23 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact680 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic59 _ _ _ fact679 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact681 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  have _h1655 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1656 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ fact29 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact682 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic59 _ _ _ fact681 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact683 : CompactSpace (sp44) :=
  propLogic1 _ _ _ fact31 Shared02.fact188 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact684 : CompactSpace (sp11) :=
  propLogic58 _ _ _ Shared03.fact181 fact683 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact685 : ¬(LocallyCompactSpace (sp44)) :=
  have _h1665 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1666 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ fact28 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact686 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic59 _ _ _ fact685 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact687 : ¬(PrespectralSpace (sp44)) :=
  have _h1671 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1672 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ fact35 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact688 : ¬(PrespectralSpace (sp11)) :=
  propLogic59 _ _ _ fact687 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact689 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have _h1677 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1678 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared02.fact187 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact690 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic59 _ _ _ fact689 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact691 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h1683 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1684 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact197 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact692 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic59 _ _ _ fact691 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact693 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic60 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact694 : ¬(Finite (sp11)) :=
  propLogic60 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact695 : Countable (sp44) :=
  propLogic1 _ _ _ fact21 Shared02.fact192 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact696 : Countable (sp11) :=
  propLogic58 _ _ _ Shared03.fact184 fact695 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact697 : ¬(FirstCountableTopology (sp44)) :=
  have _h1697 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ fact16 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact698 : ¬(FirstCountableTopology (sp11)) :=
  propLogic59 _ _ _ fact697 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact699 : ¬(SecondCountableTopology (sp44)) :=
  have _h1702 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ fact22 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact700 : ¬(SecondCountableTopology (sp11)) :=
  propLogic59 _ _ _ fact699 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact701 : ¬(BaireSpace (sp44)) :=
  have _h1707 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1708 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ fact51 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact702 : ¬(BaireSpace (sp11)) :=
  propLogic59 _ _ _ fact701 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact703 : T0Space (sp44) :=
  propLogic1 _ _ _ fact53 Shared02.fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact704 : T0Space (sp11) :=
  propLogic58 _ _ _ Shared03.fact169 fact703 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact705 : TopologyByExample.TDSpace (sp44) :=
  propLogic1 _ _ _ fact1 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact706 : ¬(T1Space (sp44)) :=
  have _h1718 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1719 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact202 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact707 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1722 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1723 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic63 _ _ _ Shared02.fact196 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact708 : ¬(T2Space (sp44)) :=
  have _h1726 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1727 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact203 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact709 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h1730 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1731 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ fact17 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1734 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1735 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact206 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact711 : ¬(Finite (sp44)) :=
  have _h1738 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1739 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact194 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact712 : TopologyByExample.TDSpace (sp49) :=
  propLogic61 _ _ _ fact1 Shared02.fact263 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact713 : T1Space (sp49) :=
  propLogic61 _ _ _ fact0 Shared02.fact259 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact714 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic54 _ _ _ Shared02.fact277 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact715 : ¬(T2Space (sp49)) :=
  propLogic52 _ _ _ fact8 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact716 : TopologyByExample.DSpace (sp49) :=
  propLogic61 _ _ _ fact63 Shared02.fact275 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact717 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic61 _ _ _ fact260 Shared02.fact284 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact718 : TopologyByExample.SoberSpace (sp49) :=
  propLogic61 _ _ _ fact27 Shared02.fact280 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact719 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic52 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact720 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic52 _ _ _ fact19 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact721 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic52 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact722 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic52 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact723 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic52 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact724 : CompactSpace (sp49) :=
  propLogic61 _ _ _ fact31 Shared02.fact269 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact725 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic52 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact726 : ¬(PrespectralSpace (sp49)) :=
  propLogic52 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact727 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic54 _ _ _ Shared02.fact268 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact728 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic52 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact729 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic52 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact730 : ¬(Finite (sp49)) :=
  propLogic52 _ _ _ fact40 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact731 : Countable (sp49) :=
  propLogic61 _ _ _ fact21 Shared02.fact274 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact732 : ¬(FirstCountableTopology (sp49)) :=
  propLogic52 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact733 : ¬(SecondCountableTopology (sp49)) :=
  propLogic52 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact734 : ¬(BaireSpace (sp49)) :=
  propLogic52 _ _ _ fact51 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact735 : T0Space (sp49) :=
  propLogic61 _ _ _ fact53 Shared02.fact281 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact736 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ Shared01.fact257 fact1 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact737 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ Shared01.fact252 fact0 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact738 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ Shared01.fact241 fact39 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact739 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact8 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact740 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ Shared01.fact253 fact63 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact741 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ Shared01.fact261 fact260 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact742 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ Shared01.fact250 fact27 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact743 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact744 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact19 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact745 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact746 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact747 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact748 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic46 _ _ _ Shared01.fact243 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact749 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact750 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact751 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ Shared01.fact242 fact271 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact752 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact753 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact754 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact40 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact755 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ Shared01.fact236 fact21 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact756 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact757 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact758 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ fact51 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact759 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic57 _ _ _ Shared01.fact260 fact53 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact760 : TopologyByExample.TDSpace (sp52) :=
  propLogic61 _ _ _ fact1 Shared02.fact179 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact761 : ¬(T1Space (sp52)) :=
  propLogic54 _ _ _ Shared02.fact180 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact762 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic54 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact763 : ¬(T2Space (sp52)) :=
  propLogic54 _ _ _ Shared02.fact181 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact764 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic54 _ _ _ Shared02.fact170 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact765 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic54 _ _ _ Shared02.fact177 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact766 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic54 _ _ _ Shared02.fact178 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact767 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic52 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact768 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic52 _ _ _ fact19 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact769 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic52 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact770 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic52 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact771 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic52 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact772 : CompactSpace (sp52) :=
  propLogic61 _ _ _ fact31 Shared02.fact165 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact773 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic52 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact774 : ¬(PrespectralSpace (sp52)) :=
  propLogic52 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact775 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic61 _ _ _ fact271 Shared02.fact164 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact776 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic52 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact777 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic54 _ _ _ Shared02.fact183 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact778 : ¬(Finite (sp52)) :=
  propLogic54 _ _ _ Shared02.fact171 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact779 : Countable (sp52) :=
  propLogic61 _ _ _ fact21 Shared02.fact169 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact780 : ¬(FirstCountableTopology (sp52)) :=
  propLogic52 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact781 : ¬(SecondCountableTopology (sp52)) :=
  propLogic52 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact782 : ¬(BaireSpace (sp52)) :=
  propLogic54 _ _ _ Shared02.fact161 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact783 : T0Space (sp52) :=
  propLogic61 _ _ _ fact53 Shared02.fact176 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact784 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact785 : ¬(T1Space (sp50)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact787 : ¬(T2Space (sp50)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact788 : TopologyByExample.DSpace (sp50) :=
  propLogic57 _ _ _ Shared03.fact175 fact63 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact789 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic57 _ _ _ Shared03.fact177 fact260 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact790 : TopologyByExample.SoberSpace (sp50) :=
  propLogic57 _ _ _ Shared03.fact176 fact27 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact791 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic44 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic44 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic44 _ _ _ fact23 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact795 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic44 _ _ _ fact29 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact796 : CompactSpace (sp50) :=
  propLogic57 _ _ _ Shared03.fact181 fact31 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact797 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic44 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact798 : ¬(PrespectralSpace (sp50)) :=
  propLogic44 _ _ _ fact35 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact799 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic57 _ _ _ Shared03.fact180 fact271 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic44 _ _ _ fact41 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact802 : ¬(Finite (sp50)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact803 : Countable (sp50) :=
  propLogic57 _ _ _ Shared03.fact184 fact21 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact804 : ¬(FirstCountableTopology (sp50)) :=
  propLogic44 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact805 : ¬(SecondCountableTopology (sp50)) :=
  propLogic44 _ _ _ fact22 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact806 : ¬(BaireSpace (sp50)) :=
  propLogic44 _ _ _ fact51 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact807 : T0Space (sp50) :=
  propLogic57 _ _ _ Shared03.fact169 fact53 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact808 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact45 Shared02.fact179 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact809 : TopologyByExample.TDSpace (sp12) :=
  propLogic58 _ _ _ fact171 fact808 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact810 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h1940 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1941 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1940
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1941
  have _h1939 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1940
    let h_nonempty := h1941
    exact (inferInstance))
  have _h1942 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact811 : ¬(T1Space (sp12)) :=
  propLogic59 _ _ _ fact810 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact812 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h1948 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1949 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1948
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1949
  have _h1947 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1948
    let h_nonempty := h1949
    exact (inferInstance))
  have _h1950 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact813 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic59 _ _ _ fact812 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact814 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h1956 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1957 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1956
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1957
  have _h1955 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1956
    let h_nonempty := h1957
    exact (inferInstance))
  have _h1958 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact815 : ¬(T2Space (sp12)) :=
  propLogic59 _ _ _ fact814 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact816 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h1964 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1965 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1964
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1965
  have _h1963 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1964
    let h_nonempty := h1965
    exact (inferInstance))
  have _h1966 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact817 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic59 _ _ _ fact816 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact818 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h1972 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1973 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1972
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1973
  have _h1971 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1972
    let h_nonempty := h1973
    exact (inferInstance))
  have _h1974 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact819 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic59 _ _ _ fact818 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact820 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h1980 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1981 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1980
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1981
  have _h1979 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1980
    let h_nonempty := h1981
    exact (inferInstance))
  have _h1982 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact821 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic59 _ _ _ fact820 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact822 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact823 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact824 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact825 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact826 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact827 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic58 _ _ _ fact196 fact826 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact828 : ¬(CompactSpace (sp12)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact829 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared02.fact167 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact830 : LocallyCompactSpace (sp12) :=
  propLogic58 _ _ _ fact201 fact829 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact831 : ¬(PrespectralSpace (sp12)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact832 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact23 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact833 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic4 _ _ fact832 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact834 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic58 _ _ _ fact242 fact833 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact835 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact836 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact837 : ¬(Finite (sp12)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact838 : ¬(Countable (sp12)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact839 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ Shared00.fact250 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
private theorem fact840 : FirstCountableTopology ℝ :=
  propLogic4 _ _ fact839 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℝ)))
private theorem fact841 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic102 _ _ fact840 fact840 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact842 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact41 Shared02.fact172 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact843 : FirstCountableTopology (sp12) :=
  propLogic58 _ _ _ fact841 fact842 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact844 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h2031 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact845 : ¬(SecondCountableTopology (sp12)) :=
  propLogic59 _ _ _ fact844 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact846 : ¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h2037 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2038 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2037
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2038
  have _h2036 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2037
    let h_nonempty := h2038
    exact (inferInstance))
  have _h2039 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic62 _ _ _ _ _ _ _ Shared02.fact161 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact847 : ¬(BaireSpace (sp12)) :=
  propLogic59 _ _ _ fact846 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact848 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact849 : T0Space (sp12) :=
  propLogic58 _ _ _ fact222 fact848 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact850 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic60 _ _ _ Shared00.fact225 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact851 : ¬(T1Space (sp0)) :=
  propLogic60 _ _ _ Shared00.fact226 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact852 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic60 _ _ _ Shared00.fact228 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact853 : ¬(T2Space (sp0)) :=
  propLogic60 _ _ _ Shared00.fact231 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact854 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic59 _ _ _ fact816 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact855 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic59 _ _ _ fact818 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact856 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic59 _ _ _ fact820 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact857 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic60 _ _ _ Shared00.fact211 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact858 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have h2065 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2066 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2065
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2066
  have _h2064 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2065
    let h_nonempty := h2066
    exact (inferInstance))
  have _h2067 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact859 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic59 _ _ _ fact858 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact860 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact20 Shared02.fact160 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact861 : TopologyByExample.BSpace (sp0) :=
  propLogic58 _ _ _ Shared00.fact212 fact860 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact862 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact22 Shared02.fact162 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact863 : TopologyByExample.CSpace (sp0) :=
  propLogic58 _ _ _ Shared00.fact213 fact862 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact864 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic58 _ _ _ Shared00.fact222 fact826 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact865 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact25 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact866 : CompactSpace (sp0) :=
  propLogic58 _ _ _ Shared00.fact220 fact865 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact867 : LocallyCompactSpace (sp0) :=
  propLogic58 _ _ _ Shared00.fact214 fact829 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact868 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared00.fact26 Shared02.fact166 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact869 : PrespectralSpace (sp0) :=
  propLogic58 _ _ _ Shared00.fact221 fact868 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact870 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic58 _ _ _ Shared00.fact219 fact833 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact871 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic60 _ _ _ Shared00.fact229 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact872 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic60 _ _ _ Shared00.fact233 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact873 : ¬(Finite (sp0)) :=
  propLogic60 _ _ _ Shared00.fact223 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact874 : ¬(Countable (sp0)) :=
  propLogic60 _ _ _ Shared00.fact210 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact875 : FirstCountableTopology (sp0) :=
  propLogic58 _ _ _ Shared00.fact224 fact842 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact876 : ¬(SecondCountableTopology (sp0)) :=
  propLogic59 _ _ _ fact844 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact877 : ¬(BaireSpace (sp0)) :=
  propLogic59 _ _ _ fact846 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact878 : T0Space (sp0) :=
  propLogic58 _ _ _ Shared00.fact208 fact848 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact879 : TopologyByExample.TDSpace (sp25) :=
  propLogic58 _ _ _ fact171 fact596 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact880 : ¬(T1Space (sp25)) :=
  propLogic59 _ _ _ fact598 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic59 _ _ _ fact600 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact882 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2117 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2117
  have _h2116 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2117
    exact (inferInstance))
  have _h2118 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact883 : ¬(T2Space (sp25)) :=
  propLogic59 _ _ _ fact882 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact884 : TopologyByExample.DSpace (sp25) :=
  propLogic58 _ _ _ fact180 fact603 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact885 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic59 _ _ _ fact605 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact886 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic59 _ _ _ fact607 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact887 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact888 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact889 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact890 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact891 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared01.fact105 Shared02.fact191 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact892 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic58 _ _ _ fact196 fact891 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact893 : ¬(CompactSpace (sp25)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact894 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared01.fact104 Shared02.fact190 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact895 : LocallyCompactSpace (sp25) :=
  propLogic58 _ _ _ fact201 fact894 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact896 : ¬(PrespectralSpace (sp25)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact897 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic59 _ _ _ fact618 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact898 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact899 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact900 : ¬(Finite (sp25)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact901 : ¬(Countable (sp25)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact902 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared01.fact112 Shared02.fact195 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact903 : FirstCountableTopology (sp25) :=
  propLogic58 _ _ _ fact841 fact902 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact904 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
private theorem fact905 : SigmaCompactSpace ℝ :=
  propLogic4 _ _ fact904 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
private theorem fact906 : LindelofSpace ℝ :=
  propLogic4 _ _ fact905 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
private theorem fact907 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic32 _ _ _ fact839 fact906 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
private theorem fact908 : SecondCountableTopology ℝ :=
  propLogic11 _ _ _ fact839 fact907 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
private theorem fact909 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic102 _ _ fact908 fact908 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact910 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared01.fact111 Shared02.fact198 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact911 : SecondCountableTopology (sp25) :=
  propLogic58 _ _ _ fact909 fact910 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact912 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2178 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2178
  have _h2177 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2178
    exact (inferInstance))
  have _h2179 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : ¬(BaireSpace (sp25)) :=
  propLogic59 _ _ _ fact912 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact914 : T0Space (sp25) :=
  propLogic58 _ _ _ fact222 fact628 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact915 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact114 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact916 : TopologyByExample.TDSpace (sp29) :=
  propLogic58 _ _ _ fact171 fact915 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact917 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact85 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact918 : T1Space (sp29) :=
  propLogic58 _ _ _ fact253 fact917 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact919 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h2195 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2195
  have _h2194 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2195
    exact (inferInstance))
  have _h2196 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic63 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact920 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic59 _ _ _ fact919 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact921 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h2202 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2202
  have _h2201 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2202
    exact (inferInstance))
  have _h2203 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact922 : ¬(T2Space (sp29)) :=
  propLogic59 _ _ _ fact921 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact923 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact86 Shared03.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact924 : TopologyByExample.DSpace (sp29) :=
  propLogic58 _ _ _ fact180 fact923 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact925 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h2213 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2213
  have _h2212 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2213
    exact (inferInstance))
  have _h2214 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact926 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic59 _ _ _ fact925 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact927 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h2220 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2220
  have _h2219 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2220
    exact (inferInstance))
  have _h2221 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact928 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic59 _ _ _ fact927 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact929 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact930 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact931 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact932 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact933 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact105 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact934 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic58 _ _ _ fact196 fact933 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact935 : ¬(CompactSpace (sp29)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact936 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact104 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact937 : LocallyCompactSpace (sp29) :=
  propLogic58 _ _ _ fact201 fact936 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact938 : ¬(PrespectralSpace (sp29)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact939 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h2247 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2247
  have _h2246 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2247
    exact (inferInstance))
  have _h2248 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact940 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic59 _ _ _ fact939 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact941 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact942 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact943 : ¬(Finite (sp29)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact944 : ¬(Countable (sp29)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact945 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact112 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact946 : FirstCountableTopology (sp29) :=
  propLogic58 _ _ _ fact841 fact945 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact947 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact111 Shared03.fact30 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact948 : SecondCountableTopology (sp29) :=
  propLogic58 _ _ _ fact909 fact947 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact949 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h2270 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2270
  have _h2269 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2270
    exact (inferInstance))
  have _h2271 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact950 : ¬(BaireSpace (sp29)) :=
  propLogic59 _ _ _ fact949 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact951 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact116 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact952 : T0Space (sp29) :=
  propLogic58 _ _ _ fact222 fact951 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact953 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic44 _ _ _ Shared02.fact227 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact954 : ¬(T1Space (sp56)) :=
  propLogic44 _ _ _ Shared02.fact228 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact955 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic44 _ _ _ Shared02.fact223 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact956 : ¬(T2Space (sp56)) :=
  propLogic44 _ _ _ Shared02.fact229 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact957 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic44 _ _ _ Shared02.fact219 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact958 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic44 _ _ _ Shared02.fact222 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact959 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic44 _ _ _ Shared02.fact226 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact960 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic46 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact961 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic46 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact962 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic46 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact963 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic46 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact964 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic57 _ _ _ fact196 Shared02.fact218 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact965 : ¬(CompactSpace (sp56)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact966 : LocallyCompactSpace (sp56) :=
  propLogic57 _ _ _ fact201 Shared02.fact217 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact967 : ¬(PrespectralSpace (sp56)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact968 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic57 _ _ _ fact242 Shared02.fact215 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact969 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact970 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic46 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact971 : ¬(Finite (sp56)) :=
  propLogic46 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact972 : ¬(Countable (sp56)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact973 : FirstCountableTopology (sp56) :=
  propLogic57 _ _ _ fact841 Shared02.fact221 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact974 : SecondCountableTopology (sp56) :=
  propLogic57 _ _ _ fact909 Shared02.fact208 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact975 : ¬(BaireSpace (sp56)) :=
  propLogic44 _ _ _ Shared02.fact213 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact976 : T0Space (sp56) :=
  propLogic57 _ _ _ fact222 Shared02.fact207 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact977 : TopologyByExample.TDSpace (sp57) :=
  propLogic57 _ _ _ fact171 Shared02.fact179 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact978 : ¬(T1Space (sp57)) :=
  propLogic44 _ _ _ Shared02.fact180 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact979 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact980 : ¬(T2Space (sp57)) :=
  propLogic44 _ _ _ Shared02.fact181 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact981 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact170 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact982 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact177 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact983 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact178 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact984 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic46 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact985 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic46 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact986 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic46 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact987 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic46 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact988 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic57 _ _ _ fact196 Shared02.fact168 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact989 : ¬(CompactSpace (sp57)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact990 : LocallyCompactSpace (sp57) :=
  propLogic57 _ _ _ fact201 Shared02.fact167 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact991 : ¬(PrespectralSpace (sp57)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact992 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic57 _ _ _ fact242 Shared02.fact164 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact993 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact994 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact183 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact995 : ¬(Finite (sp57)) :=
  propLogic44 _ _ _ Shared02.fact171 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact996 : ¬(Countable (sp57)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact997 : FirstCountableTopology (sp57) :=
  propLogic57 _ _ _ fact841 Shared02.fact172 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact998 : SecondCountableTopology (sp57) :=
  propLogic57 _ _ _ fact909 Shared02.fact175 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact999 : ¬(BaireSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact161 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1000 : T0Space (sp57) :=
  propLogic57 _ _ _ fact222 Shared02.fact176 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1001 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h2377 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2377
  have _h2376 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2377
    exact (inferInstance))
  have _h2378 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1002 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic59 _ _ _ fact1001 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h2384 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2384
  have _h2383 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2384
    exact (inferInstance))
  have _h2385 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact190 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1004 : ¬(T1Space (sp33)) :=
  propLogic59 _ _ _ fact1003 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h2391 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2391
  have _h2390 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2391
    exact (inferInstance))
  have _h2392 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact113 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1006 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic59 _ _ _ fact1005 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h2398 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2398
  have _h2397 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2398
    exact (inferInstance))
  have _h2399 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1008 : ¬(T2Space (sp33)) :=
  propLogic59 _ _ _ fact1007 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact86 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1010 : TopologyByExample.DSpace (sp33) :=
  propLogic58 _ _ _ fact180 fact1009 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h2409 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2409
  have _h2408 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2409
    exact (inferInstance))
  have _h2410 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1012 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic59 _ _ _ fact1011 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h2416 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2416
  have _h2415 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2416
    exact (inferInstance))
  have _h2417 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1014 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic59 _ _ _ fact1013 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1016 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1017 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1018 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1019 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact105 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1020 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic58 _ _ _ fact196 fact1019 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1021 : ¬(CompactSpace (sp33)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1022 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact104 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1023 : LocallyCompactSpace (sp33) :=
  propLogic58 _ _ _ fact201 fact1022 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1024 : ¬(PrespectralSpace (sp33)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1025 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact95 Shared03.fact179 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1026 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact1025 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1027 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic58 _ _ _ fact242 fact1026 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1028 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1030 : ¬(Finite (sp33)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1031 : ¬(Countable (sp33)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1032 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact112 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1033 : FirstCountableTopology (sp33) :=
  propLogic58 _ _ _ fact841 fact1032 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1034 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact111 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1035 : SecondCountableTopology (sp33) :=
  propLogic58 _ _ _ fact909 fact1034 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1036 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h2465 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2465
  have _h2464 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2465
    exact (inferInstance))
  have _h2466 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1037 : ¬(BaireSpace (sp33)) :=
  propLogic59 _ _ _ fact1036 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1038 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact116 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1039 : T0Space (sp33) :=
  propLogic58 _ _ _ fact222 fact1038 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1040 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic40 _ _ Shared01.fact114 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact1041 : TopologyByExample.TDSpace (sp39) :=
  propLogic57 _ _ _ fact171 fact1040 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1042 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h2480 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2480
  have _h2479 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2480
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact1043 : ¬(T1Space (sp39)) :=
  propLogic44 _ _ _ fact1042 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1044 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h2486 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2486
  have _h2485 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2486
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact1045 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic44 _ _ _ fact1044 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1046 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h2492 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2492
  have _h2491 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2492
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact1047 : ¬(T2Space (sp39)) :=
  propLogic44 _ _ _ fact1046 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1048 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic40 _ _ Shared01.fact86 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact1049 : TopologyByExample.DSpace (sp39) :=
  propLogic57 _ _ _ fact180 fact1048 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1050 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic43 _ _ Shared01.fact87 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact1051 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic44 _ _ _ fact1050 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1052 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic43 _ _ Shared01.fact88 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact1053 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic44 _ _ _ fact1052 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1054 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic43 _ _ Shared01.fact84 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
private theorem fact1055 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic44 _ _ _ fact1054 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic43 _ _ Shared01.fact115 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact1057 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic44 _ _ _ fact1056 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1058 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic43 _ _ Shared01.fact90 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact1059 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic44 _ _ _ fact1058 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1060 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic43 _ _ Shared01.fact89 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact1061 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic44 _ _ _ fact1060 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1062 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic40 _ _ Shared01.fact105 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1063 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic57 _ _ _ fact196 fact1062 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1064 : ¬(CompactSpace (sp39)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1065 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic40 _ _ Shared01.fact104 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1066 : LocallyCompactSpace (sp39) :=
  propLogic57 _ _ _ fact201 fact1065 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1067 : ¬(PrespectralSpace (sp39)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1068 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic40 _ _ Shared01.fact96 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact1069 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic57 _ _ _ fact242 fact1068 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1070 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1071 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h2544 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2544
  have _h2543 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2544
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact1072 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic44 _ _ _ fact1071 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1073 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic43 _ _ Shared01.fact110 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact1074 : ¬(Finite (sp39)) :=
  propLogic44 _ _ _ fact1073 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1075 : ¬(Countable (sp39)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1076 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic40 _ _ Shared01.fact112 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1077 : FirstCountableTopology (sp39) :=
  propLogic57 _ _ _ fact841 fact1076 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1078 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic40 _ _ Shared01.fact111 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1079 : SecondCountableTopology (sp39) :=
  propLogic57 _ _ _ fact909 fact1078 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1080 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic43 _ _ Shared01.fact94 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact1081 : ¬(BaireSpace (sp39)) :=
  propLogic44 _ _ _ fact1080 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1082 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic40 _ _ Shared01.fact116 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact1083 : T0Space (sp39) :=
  propLogic57 _ _ _ fact222 fact1082 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1084 : TopologyByExample.TDSpace (sp63) :=
  propLogic57 _ _ _ fact171 Shared01.fact114 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1085 : T1Space (sp63) :=
  propLogic57 _ _ _ fact253 Shared01.fact85 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1086 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic44 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1087 : ¬(T2Space (sp63)) :=
  propLogic44 _ _ _ Shared01.fact117 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1088 : TopologyByExample.DSpace (sp63) :=
  propLogic57 _ _ _ fact180 Shared01.fact86 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1089 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic44 _ _ _ Shared01.fact87 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1090 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic44 _ _ _ Shared01.fact88 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1091 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic44 _ _ _ Shared01.fact84 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1092 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic44 _ _ _ Shared01.fact115 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1093 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic44 _ _ _ Shared01.fact90 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1094 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic44 _ _ _ Shared01.fact89 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1095 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic57 _ _ _ fact196 Shared01.fact105 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1096 : ¬(CompactSpace (sp63)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1097 : LocallyCompactSpace (sp63) :=
  propLogic57 _ _ _ fact201 Shared01.fact104 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1098 : ¬(PrespectralSpace (sp63)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1099 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic57 _ _ _ fact242 Shared01.fact96 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1100 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1101 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic44 _ _ _ Shared01.fact119 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1102 : ¬(Finite (sp63)) :=
  propLogic44 _ _ _ Shared01.fact110 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1103 : ¬(Countable (sp63)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1104 : FirstCountableTopology (sp63) :=
  propLogic57 _ _ _ fact841 Shared01.fact112 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1105 : SecondCountableTopology (sp63) :=
  propLogic57 _ _ _ fact909 Shared01.fact111 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1106 : ¬(BaireSpace (sp63)) :=
  propLogic44 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1107 : T0Space (sp63) :=
  propLogic57 _ _ _ fact222 Shared01.fact116 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1108 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic43 _ _ fact953 («conditional_rule.open-extension-t-d» (X := (sp56)))
private theorem fact1109 : ¬(T1Space (sp28)) :=
  have h2622 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2622
  have h2623 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2623
  have h2621 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2621
  have _h2620 : Nonempty (sp56) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact1110 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have h2628 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2628
  have h2629 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2629
  have h2627 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2627
  have _h2626 : Nonempty (sp56) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact1111 : ¬(T2Space (sp28)) :=
  have h2634 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2634
  have h2635 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2635
  have h2633 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2633
  have _h2632 : Nonempty (sp56) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact1112 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic43 _ _ fact957 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact1113 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic43 _ _ fact958 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact1114 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic43 _ _ fact959 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact1115 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic43 _ _ fact960 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact1116 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic43 _ _ fact961 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact1117 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic43 _ _ fact962 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact1118 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic43 _ _ fact963 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact1119 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic40 _ _ fact964 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact1120 : CompactSpace (sp28) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact1121 : LocallyCompactSpace (sp28) :=
  propLogic40 _ _ fact966 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact1122 : ¬(PrespectralSpace (sp28)) :=
  propLogic43 _ _ fact967 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact1123 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic40 _ _ fact968 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact1124 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic43 _ _ fact969 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact1125 : ¬(ZeroDimensionalSpace (sp28)) :=
  have h2666 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2666
  have h2667 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2667
  have h2665 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2665
  have _h2664 : Nonempty (sp56) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1126 : ¬(Finite (sp28)) :=
  propLogic43 _ _ fact971 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact1127 : ¬(Countable (sp28)) :=
  propLogic43 _ _ fact972 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact1128 : FirstCountableTopology (sp28) :=
  propLogic40 _ _ fact973 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact1129 : SecondCountableTopology (sp28) :=
  propLogic40 _ _ fact974 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact1130 : ¬(BaireSpace (sp28)) :=
  propLogic43 _ _ fact975 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact1131 : T0Space (sp28) :=
  propLogic40 _ _ fact976 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact1132 : TopologyByExample.TDSpace (sp41) :=
  propLogic40 _ _ fact1084 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact1133 : ¬(T1Space (sp41)) :=
  have h2686 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2686
  have h2687 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2687
  have h2685 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2685
  have _h2684 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact1134 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have h2692 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2692
  have h2693 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2693
  have h2691 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2691
  have _h2690 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact1135 : ¬(T2Space (sp41)) :=
  have h2698 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2698
  have h2699 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2699
  have h2697 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2697
  have _h2696 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact1136 : TopologyByExample.DSpace (sp41) :=
  propLogic40 _ _ fact1088 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact1137 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic43 _ _ fact1089 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact1138 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic43 _ _ fact1090 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic43 _ _ fact1091 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact1140 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic43 _ _ fact1092 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic43 _ _ fact1093 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact1142 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic43 _ _ fact1094 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact1143 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic40 _ _ fact1095 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact1144 : CompactSpace (sp41) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact1145 : LocallyCompactSpace (sp41) :=
  propLogic40 _ _ fact1097 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact1146 : ¬(PrespectralSpace (sp41)) :=
  propLogic43 _ _ fact1098 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact1147 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic40 _ _ fact1099 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact1148 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic43 _ _ fact1100 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact1149 : ¬(ZeroDimensionalSpace (sp41)) :=
  have h2730 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2730
  have h2731 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2731
  have h2729 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2729
  have _h2728 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1150 : ¬(Finite (sp41)) :=
  propLogic43 _ _ fact1102 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact1151 : ¬(Countable (sp41)) :=
  propLogic43 _ _ fact1103 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact1152 : FirstCountableTopology (sp41) :=
  propLogic40 _ _ fact1104 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact1153 : SecondCountableTopology (sp41) :=
  propLogic40 _ _ fact1105 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact1154 : ¬(BaireSpace (sp41)) :=
  propLogic43 _ _ fact1106 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact1155 : T0Space (sp41) :=
  propLogic40 _ _ fact1107 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact1156 : ¬(TopologyByExample.TDSpace (sp32)) :=
  have _h2747 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2748 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1157 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic44 _ _ _ fact1156 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1158 : ¬(T1Space (sp6)) :=
  propLogic46 _ _ _ Shared02.fact180 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1159 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic46 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1160 : ¬(T2Space (sp6)) :=
  propLogic46 _ _ _ Shared02.fact181 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1161 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic46 _ _ _ Shared02.fact170 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1162 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic46 _ _ _ Shared02.fact177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1163 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic46 _ _ _ Shared02.fact178 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1164 : ¬(AlexandrovDiscrete (sp32)) :=
  have _h2765 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2766 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact171 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic44 _ _ _ fact1164 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1166 : TopologyByExample.CSpace (sp32) :=
  propLogic22 _ _ _ Shared03.fact219 Shared03.fact173 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1167 : TopologyByExample.DSpace (sp32) :=
  propLogic22 _ _ _ Shared03.fact227 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1168 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic17 _ _ _ fact1166 fact1167 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp32)))
private theorem fact1169 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic57 _ _ _ Shared02.fact174 fact1168 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1170 : TopologyByExample.BSpace (sp32) :=
  propLogic22 _ _ _ Shared03.fact216 Shared03.fact172 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1171 : TopologyByExample.BSpace (sp6) :=
  propLogic57 _ _ _ Shared02.fact160 fact1170 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1172 : TopologyByExample.CSpace (sp6) :=
  propLogic57 _ _ _ Shared02.fact162 fact1166 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1173 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic22 _ _ _ Shared03.fact225 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1174 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic57 _ _ _ Shared02.fact168 fact1173 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1175 : CompactSpace (sp32) :=
  propLogic22 _ _ _ Shared03.fact221 Shared03.fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1176 : CompactSpace (sp6) :=
  propLogic57 _ _ _ Shared02.fact165 fact1175 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1177 : LocallyCompactSpace (sp32) :=
  propLogic22 _ _ _ Shared03.fact224 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1178 : LocallyCompactSpace (sp6) :=
  propLogic57 _ _ _ Shared02.fact167 fact1177 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1179 : PrespectralSpace (sp32) :=
  propLogic22 _ _ _ Shared03.fact222 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1180 : PrespectralSpace (sp6) :=
  propLogic57 _ _ _ Shared02.fact166 fact1179 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1181 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  have _h2801 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2802 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared03.fact220 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1182 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic44 _ _ _ fact1181 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1183 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  have _h2807 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2808 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact233 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic44 _ _ _ fact1183 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1185 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic46 _ _ _ Shared02.fact183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1186 : ¬(Finite (sp6)) :=
  propLogic46 _ _ _ Shared02.fact171 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1187 : Countable (sp32) :=
  propLogic22 _ _ _ Shared03.fact226 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1188 : Countable (sp6) :=
  propLogic57 _ _ _ Shared02.fact169 fact1187 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1189 : FirstCountableTopology (sp32) :=
  propLogic22 _ _ _ Shared03.fact229 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1190 : FirstCountableTopology (sp6) :=
  propLogic57 _ _ _ Shared02.fact172 fact1189 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1191 : SecondCountableTopology (sp32) :=
  propLogic22 _ _ _ Shared03.fact237 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1192 : SecondCountableTopology (sp6) :=
  propLogic57 _ _ _ Shared02.fact175 fact1191 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1193 : ¬(BaireSpace (sp6)) :=
  propLogic46 _ _ _ Shared02.fact161 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1194 : T0Space (sp32) :=
  propLogic22 _ _ _ Shared03.fact239 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1195 : T0Space (sp6) :=
  propLogic57 _ _ _ Shared02.fact176 fact1194 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp32)))
private theorem fact1196 : TopologyByExample.TDSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact240 Shared02.fact179 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1197 : ¬(T1Space (sp34)) :=
  propLogic44 _ _ _ Shared02.fact180 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1198 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic44 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1199 : ¬(T2Space (sp34)) :=
  propLogic44 _ _ _ Shared02.fact181 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1200 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic44 _ _ _ Shared02.fact170 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1201 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic44 _ _ _ Shared02.fact177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1202 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic44 _ _ _ Shared02.fact178 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1203 : AlexandrovDiscrete (sp34) :=
  propLogic57 _ _ _ Shared03.fact215 Shared02.fact159 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1204 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact236 Shared02.fact174 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1205 : TopologyByExample.BSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact216 Shared02.fact160 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1206 : TopologyByExample.CSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact219 Shared02.fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1207 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact225 Shared02.fact168 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1208 : CompactSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact221 Shared02.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1209 : LocallyCompactSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact224 Shared02.fact167 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1210 : PrespectralSpace (sp34) :=
  propLogic57 _ _ _ Shared03.fact222 Shared02.fact166 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1211 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic46 _ _ _ Shared03.fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1212 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic46 _ _ _ Shared03.fact233 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic44 _ _ _ Shared02.fact183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1214 : ¬(Finite (sp34)) :=
  propLogic44 _ _ _ Shared02.fact171 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1215 : Countable (sp34) :=
  propLogic57 _ _ _ Shared03.fact226 Shared02.fact169 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1216 : FirstCountableTopology (sp34) :=
  propLogic57 _ _ _ Shared03.fact229 Shared02.fact172 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1217 : SecondCountableTopology (sp34) :=
  propLogic57 _ _ _ Shared03.fact237 Shared02.fact175 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1218 : ¬(BaireSpace (sp34)) :=
  propLogic44 _ _ _ Shared02.fact161 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1219 : T0Space (sp34) :=
  propLogic57 _ _ _ Shared03.fact239 Shared02.fact176 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1220 : TopologyByExample.TDSpace (sp30) :=
  propLogic58 _ _ _ fact171 fact91 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1221 : TopologyByExample.TDSpace (sp5) :=
  propLogic40 _ _ fact1220 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact1222 : ¬(T1Space (sp5)) :=
  have h2888 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2888
  have h2889 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2889
  have h2887 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2887
  have _h2886 : Nonempty (sp30) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1223 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have h2894 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2894
  have h2895 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2895
  have h2893 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2893
  have _h2892 : Nonempty (sp30) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1224 : ¬(T2Space (sp5)) :=
  have h2900 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2900
  have h2901 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2901
  have h2899 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2899
  have _h2898 : Nonempty (sp30) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1225 : TopologyByExample.DSpace (sp30) :=
  propLogic58 _ _ _ fact180 fact98 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1226 : TopologyByExample.DSpace (sp5) :=
  propLogic40 _ _ fact1225 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1227 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic59 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1228 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic43 _ _ fact1227 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1229 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic59 _ _ _ fact102 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1230 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic43 _ _ fact1229 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1231 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1232 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic65 _ _ fact1231 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1233 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1234 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic66 _ _ _ fact1233 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1235 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1236 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic43 _ _ fact1235 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1237 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1238 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic43 _ _ fact1237 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1239 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared03.fact52 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1240 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic58 _ _ _ fact196 fact1239 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1241 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic40 _ _ fact1240 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1242 : ¬(CompactSpace (sp30)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1243 : ¬(CompactSpace (sp5)) :=
  propLogic43 _ _ fact1242 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1244 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared03.fact51 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1245 : LocallyCompactSpace (sp30) :=
  propLogic58 _ _ _ fact201 fact1244 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1246 : LocallyCompactSpace (sp5) :=
  propLogic40 _ _ fact1245 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1247 : ¬(PrespectralSpace (sp30)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1248 : ¬(PrespectralSpace (sp5)) :=
  propLogic43 _ _ fact1247 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1249 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic59 _ _ _ fact113 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1250 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic43 _ _ fact1249 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1251 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1252 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic43 _ _ fact1251 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1253 : ¬(ZeroDimensionalSpace (sp5)) :=
  have h2962 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2962
  have h2963 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h2963
  have h2961 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h2961
  have _h2960 : Nonempty (sp30) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1254 : ¬(Finite (sp30)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1255 : ¬(Finite (sp5)) :=
  propLogic43 _ _ fact1254 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1256 : ¬(Countable (sp30)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1257 : ¬(Countable (sp5)) :=
  propLogic43 _ _ fact1256 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1258 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2976 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ Shared03.fact38 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1259 : ¬(FirstCountableTopology (sp30)) :=
  propLogic59 _ _ _ fact1258 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1260 : ¬(FirstCountableTopology (sp5)) :=
  propLogic43 _ _ fact1259 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1261 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2983 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ Shared03.fact56 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1262 : ¬(SecondCountableTopology (sp30)) :=
  propLogic59 _ _ _ fact1261 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1263 : ¬(SecondCountableTopology (sp5)) :=
  propLogic43 _ _ fact1262 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1264 : BaireSpace (sp5) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1265 : T0Space (sp30) :=
  propLogic58 _ _ _ fact222 fact123 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1266 : T0Space (sp5) :=
  propLogic40 _ _ fact1265 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1267 : T1Space (sp30) :=
  propLogic58 _ _ _ fact253 fact93 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1268 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic59 _ _ _ fact95 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1269 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3000 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3001 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3000
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3001
  have h3002 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3000
    let h_uncountable := h3001
    exact (inferInstance))
  let : Infinite ℝ := h3002
  have _h2999 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3000
    let h_uncountable := h3001
    let h_infinite := h3002
    exact (inferInstance))
  have _h3003 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1270 : ¬(T2Space (sp30)) :=
  propLogic59 _ _ _ fact1269 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1271 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1272 : BaireSpace (ℝ × ℝ) :=
  have _h3010 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h3011 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic115 _ _ _ _ _ Shared00.fact251 Shared00.fact258 Shared00.fact263 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
private theorem fact1273 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have h3015 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3016 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3015
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3016
  have h3017 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3015
    let h_uncountable := h3016
    exact (inferInstance))
  let : Infinite ℝ := h3017
  have _h3014 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3015
    let h_uncountable := h3016
    let h_infinite := h3017
    exact (inferInstance))
  have _h3018 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared03.fact46 Shared03.fact20 Shared03.fact22 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1274 : BaireSpace (sp30) :=
  propLogic58 _ _ _ fact1272 fact1273 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1275 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic43 _ _ fact225 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1276 : ¬(T1Space (sp21)) :=
  have h3026 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3026
  have h3027 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3027
  have h3025 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3025
  have _h3024 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1277 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have h3032 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3032
  have h3033 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3033
  have h3031 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3031
  have _h3030 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1278 : ¬(T2Space (sp21)) :=
  have h3038 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3038
  have h3039 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3039
  have h3037 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3037
  have _h3036 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1279 : TopologyByExample.DSpace (sp21) :=
  propLogic40 _ _ fact229 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1280 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic43 _ _ fact230 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1281 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic43 _ _ fact231 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1282 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic65 _ _ fact232 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1283 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic66 _ _ _ fact233 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1284 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic43 _ _ fact234 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1285 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic43 _ _ fact235 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1286 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic43 _ _ fact236 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1287 : ¬(CompactSpace (sp21)) :=
  propLogic43 _ _ fact237 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1288 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic43 _ _ fact238 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1289 : ¬(PrespectralSpace (sp21)) :=
  propLogic43 _ _ fact239 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1290 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic40 _ _ fact243 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1291 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic43 _ _ fact244 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1292 : ¬(ZeroDimensionalSpace (sp21)) :=
  have h3070 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3070
  have h3071 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3071
  have h3069 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3069
  have _h3068 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1293 : ¬(Finite (sp21)) :=
  propLogic43 _ _ fact246 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1294 : ¬(Countable (sp21)) :=
  propLogic43 _ _ fact247 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1295 : ¬(FirstCountableTopology (sp21)) :=
  propLogic43 _ _ fact248 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1296 : ¬(SecondCountableTopology (sp21)) :=
  propLogic43 _ _ fact249 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1297 : BaireSpace (sp21) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1298 : T0Space (sp21) :=
  propLogic40 _ _ fact251 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1299 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact1300 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic4 _ _ fact1299 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact1301 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact1300 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact1302 : R0Space TopologyByExample.SequentialFan :=
  propLogic4 _ _ fact1301 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact1303 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact1304 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact1303 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact1305 : T0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact1304 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact1306 : T1Space TopologyByExample.SequentialFan :=
  propLogic17 _ _ _ fact1302 fact1305 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact1307 : T1Space (sp60) :=
  propLogic70 _ _ fact1306 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact1308 : TopologyByExample.TDSpace (sp60) :=
  propLogic4 _ _ fact1307 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp60)))
private theorem fact1309 : TopologyByExample.TDSpace (sp48) :=
  propLogic57 _ _ _ fact171 fact1308 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1310 : T1Space (sp48) :=
  propLogic57 _ _ _ fact253 fact1307 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1311 : TopologyByExample.KCSpace (sp60) := TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
private theorem fact1312 : TopologyByExample.KCSpace (sp48) :=
  propLogic57 _ _ _ fact241 fact1311 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1313 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact1314 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact1313 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact1315 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic9 _ _ _ fact1301 fact1314 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact1316 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact1317 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic15 _ _ _ fact1315 fact1316 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1318 : ¬(T2Space (sp60)) :=
  propLogic98 _ _ _ fact1317 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact1319 : ¬(T2Space (sp48)) :=
  propLogic44 _ _ _ fact1318 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1320 : TopologyByExample.DSpace (sp60) :=
  propLogic4 _ _ fact1307 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp60)))
private theorem fact1321 : TopologyByExample.DSpace (sp48) :=
  propLogic57 _ _ _ fact180 fact1320 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1322 : T25Space TopologyByExample.SequentialFan :=
  propLogic32 _ _ _ fact1305 fact1301 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact1323 : T2Space TopologyByExample.SequentialFan :=
  propLogic4 _ _ fact1322 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact1324 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic89 _ _ _ _ _ _ _ _ _ _ fact1323 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1325 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic57 _ _ _ fact259 fact1324 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1326 : TopologyByExample.SoberSpace (sp60) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ fact1323 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1327 : TopologyByExample.SoberSpace (sp48) :=
  propLogic57 _ _ _ fact258 fact1326 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1328 : ¬(FirstCountableTopology (sp60)) :=
  propLogic48 _ _ fact1316 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1329 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic5 _ _ fact1328 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp60)))
private theorem fact1330 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic44 _ _ _ fact1329 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1331 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic12 _ _ _ fact1308 fact1329 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp60)))
private theorem fact1332 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic44 _ _ _ fact1331 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1333 : Countable (sp60) :=
  propLogic70 _ _ fact1313 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1334 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic10 _ _ fact1316 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1335 : ¬(SecondCountableTopology (sp60)) :=
  propLogic48 _ _ fact1334 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1336 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic24 _ _ _ fact1333 fact1335 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp60)))
private theorem fact1337 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic5 _ _ fact1336 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp60)))
private theorem fact1338 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic44 _ _ _ fact1337 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1339 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic44 _ _ _ fact1336 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1340 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic5 _ _ fact1317 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1341 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic99 _ _ _ _ _ _ _ _ _ _ fact1340 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1342 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic6 _ _ _ fact1326 fact1341 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp60)))
private theorem fact1343 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic44 _ _ _ fact1342 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1344 : ¬(CompactSpace (sp48)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1345 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic44 _ _ _ fact1341 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1346 : ¬(PrespectralSpace (sp60)) :=
  propLogic5 _ _ fact1341 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp60)))
private theorem fact1347 : ¬(PrespectralSpace (sp48)) :=
  propLogic44 _ _ _ fact1346 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1348 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic84 _ _ _ _ _ _ _ _ _ _ fact1323 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1349 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic57 _ _ _ fact242 fact1348 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1350 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic5 _ _ fact1334 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1351 : ¬(Finite (sp60)) :=
  propLogic69 _ _ fact1350 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic15 _ _ _ fact1311 fact1351 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (sp60)))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic44 _ _ _ fact1352 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1354 : ¬(CompletelyRegularSpace (sp60)) :=
  propLogic113 _ _ _ _ fact1306 fact1317 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.SequentialFan)))
private theorem fact1355 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic10 _ _ fact1354 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp60)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic44 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1357 : ¬(Finite (sp48)) :=
  propLogic44 _ _ _ fact1351 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1358 : ¬(Countable (sp48)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1359 : ¬(FirstCountableTopology (sp48)) :=
  propLogic44 _ _ _ fact1328 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1360 : ¬(SecondCountableTopology (sp48)) :=
  propLogic44 _ _ _ fact1335 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1361 : TopologyByExample.ScatteredSpace (sp60) :=
  propLogic70 _ _ fact1304 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact1362 : BaireSpace (sp60) :=
  propLogic4 _ _ fact1361 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp60)))
private theorem fact1363 : BaireSpace (sp48) :=
  propLogic57 _ _ _ fact1272 fact1362 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1364 : T0Space (sp60) :=
  propLogic70 _ _ fact1305 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact1365 : T0Space (sp48) :=
  propLogic57 _ _ _ fact222 fact1364 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact1366 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic69 _ _ fact281 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1367 : ¬(T1Space (sp2)) :=
  propLogic10 _ _ fact1366 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1368 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic69 _ _ fact286 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic5 _ _ fact1368 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1370 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic45 _ («conditional_rule.closed-extension-path-connected» (X := (sp23)))
private theorem fact1371 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp23)) :=
  have h3224 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3224
  have h3225 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3225
  have h3223 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3223
  have _h3222 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp54)))
private theorem fact1372 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic48 _ _ fact1371 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp23)))
private theorem fact1373 : ¬(T2Space (sp2)) :=
  propLogic15 _ _ _ fact1370 fact1372 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1374 : TopologyByExample.DSpace (sp2) :=
  propLogic70 _ _ fact285 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1375 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic69 _ _ fact287 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1376 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic48 _ _ fact288 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1377 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic71 _ _ _ fact289 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1378 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic69 _ _ fact290 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1379 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic69 _ _ fact291 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1380 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic69 _ _ fact292 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1381 : CompactSpace (sp2) :=
  propLogic70 _ _ fact293 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1382 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic69 _ _ fact294 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1383 : ¬(PrespectralSpace (sp2)) :=
  propLogic69 _ _ fact295 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1384 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic70 _ _ fact296 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1385 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic69 _ _ fact297 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1386 : LocallyPathConnectedSpace (sp2) :=
  propLogic45 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp23)))
private theorem fact1387 : LocallyConnectedSpace (sp2) :=
  propLogic4 _ _ fact1386 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1388 : CountablyCompactSpace (sp23) :=
  propLogic45 _ («conditional_rule.open-extension-countably-compact» (X := (sp54)))
private theorem fact1389 : CountablyCompactSpace (sp2) :=
  propLogic70 _ _ fact1388 («conditional_rule.closed-extension-countably-compact» (X := (sp23)))
private theorem fact1390 : ¬(FirstCountableTopology (sp2)) :=
  propLogic69 _ _ fact301 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1391 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic18 _ _ _ fact1389 fact1390 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic18 _ _ _ fact1387 fact1391 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1393 : ¬(Finite (sp2)) :=
  propLogic69 _ _ fact299 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1394 : ¬(Countable (sp2)) :=
  propLogic69 _ _ fact300 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1395 : ¬(SecondCountableTopology (sp2)) :=
  propLogic69 _ _ fact302 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1396 : BaireSpace (sp2) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1397 : T0Space (sp2) :=
  propLogic70 _ _ fact304 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1398 : TopologyByExample.TDSpace (Circle × Circle) :=
  propLogic102 _ _ Shared00.fact16 Shared00.fact16 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact1399 : TopologyByExample.TDSpace (sp43) :=
  propLogic61 _ _ _ fact1398 fact1308 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1400 : T1Space (Circle × Circle) :=
  propLogic102 _ _ Shared00.fact10 Shared00.fact10 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact1401 : T1Space (sp43) :=
  propLogic61 _ _ _ fact1400 fact1307 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1402 : T2Space (Circle × Circle) :=
  propLogic102 _ _ Shared00.fact9 Shared00.fact9 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact1403 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic4 _ _ fact1402 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
private theorem fact1404 : TopologyByExample.KCSpace (sp43) :=
  propLogic61 _ _ _ fact1403 fact1311 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1405 : ¬(T2Space (sp43)) :=
  propLogic54 _ _ _ fact1318 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1406 : TopologyByExample.DSpace (Circle × Circle) :=
  propLogic102 _ _ Shared00.fact11 Shared00.fact11 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact1407 : TopologyByExample.DSpace (sp43) :=
  propLogic61 _ _ _ fact1406 fact1320 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1408 : TopologyByExample.SoberSpace (Circle × Circle) :=
  propLogic102 _ _ Shared00.fact15 Shared00.fact15 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact1409 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic0 _ _ fact1408 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Circle × Circle)))
private theorem fact1410 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic61 _ _ _ fact1409 fact1324 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1411 : TopologyByExample.SoberSpace (sp43) :=
  propLogic61 _ _ _ fact1408 fact1326 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1412 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic54 _ _ _ fact1329 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1413 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic54 _ _ _ fact1331 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1414 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic54 _ _ _ fact1337 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1415 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic54 _ _ _ fact1336 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1416 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic54 _ _ _ fact1342 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1417 : CompactSpace (Circle × Circle) :=
  propLogic102 _ _ Shared00.fact0 Shared00.fact0 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact1418 : CompactSpace (sp60) :=
  propLogic45 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1419 : CompactSpace (sp43) :=
  propLogic61 _ _ _ fact1417 fact1418 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1420 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic54 _ _ _ fact1341 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1421 : ¬(PrespectralSpace (sp43)) :=
  propLogic54 _ _ _ fact1346 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1422 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic4 _ _ fact1403 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
private theorem fact1423 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic61 _ _ _ fact1422 fact1348 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1424 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic54 _ _ _ fact1352 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1425 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic54 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1426 : ¬(Finite (sp43)) :=
  propLogic54 _ _ _ fact1351 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1427 : ¬(Countable (Circle × Circle)) :=
  have _h3337 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h3338 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic103 _ _ Shared00.fact8 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact1428 : ¬(Countable (sp43)) :=
  propLogic52 _ _ _ fact1427 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1429 : ¬(FirstCountableTopology (sp43)) :=
  propLogic54 _ _ _ fact1328 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1430 : ¬(SecondCountableTopology (sp43)) :=
  propLogic54 _ _ _ fact1335 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1431 : BaireSpace (Circle × Circle) :=
  have _h3347 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h3348 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic115 _ _ _ _ _ Shared00.fact4 Shared00.fact14 Shared00.fact18 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (Circle)))
private theorem fact1432 : BaireSpace (sp43) :=
  propLogic61 _ _ _ fact1431 fact1362 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1433 : T0Space (Circle × Circle) :=
  propLogic102 _ _ Shared00.fact17 Shared00.fact17 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact1434 : T0Space (sp43) :=
  propLogic61 _ _ _ fact1433 fact1364 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp60)))
private theorem fact1435 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h3358 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3359 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3358
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3359
  have _h3357 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3358
    let h_nonempty := h3359
    exact (inferInstance))
  have _h3360 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1436 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic59 _ _ _ fact1435 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1437 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h3366 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3367 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3366
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3367
  have _h3365 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3366
    let h_nonempty := h3367
    exact (inferInstance))
  have _h3368 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1438 : ¬(T1Space (sp13)) :=
  propLogic59 _ _ _ fact1437 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1439 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h3374 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3375 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3374
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3375
  have _h3373 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3374
    let h_nonempty := h3375
    exact (inferInstance))
  have _h3376 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1440 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic59 _ _ _ fact1439 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1441 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h3382 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3383 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3382
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3383
  have _h3381 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3382
    let h_nonempty := h3383
    exact (inferInstance))
  have _h3384 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1442 : ¬(T2Space (sp13)) :=
  propLogic59 _ _ _ fact1441 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1443 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h3390 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3391 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3390
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3391
  have _h3389 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3390
    let h_nonempty := h3391
    exact (inferInstance))
  have _h3392 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1444 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic59 _ _ _ fact1443 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1445 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h3398 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3399 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3398
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3399
  have _h3397 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3398
    let h_nonempty := h3399
    exact (inferInstance))
  have _h3400 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1446 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic59 _ _ _ fact1445 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1447 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h3406 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3407 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3406
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3407
  have _h3405 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3406
    let h_nonempty := h3407
    exact (inferInstance))
  have _h3408 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1448 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic59 _ _ _ fact1447 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1449 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1450 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1451 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1452 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1453 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1454 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic58 _ _ _ fact196 fact1453 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1455 : ¬(CompactSpace (sp13)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1456 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1457 : LocallyCompactSpace (sp13) :=
  propLogic58 _ _ _ fact201 fact1456 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1458 : ¬(PrespectralSpace (sp13)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1459 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared00.fact23 Shared03.fact250 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1460 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact1459 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1461 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic58 _ _ _ fact242 fact1460 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1462 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1463 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1464 : ¬(Finite (sp13)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1465 : ¬(Countable (sp13)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1466 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h3448 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3449 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3448
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3449
  have _h3447 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3448
    let h_nonempty := h3449
    exact (inferInstance))
  propLogic48 _ _ Shared03.fact245 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1467 : ¬(FirstCountableTopology (sp13)) :=
  propLogic59 _ _ _ fact1466 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1468 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h3454 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1469 : ¬(SecondCountableTopology (sp13)) :=
  propLogic59 _ _ _ fact1468 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1470 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have h3460 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3461 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3460
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3461
  have _h3459 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3460
    let h_nonempty := h3461
    exact (inferInstance))
  have _h3462 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared00.fact21 Shared03.fact254 Shared03.fact259 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1471 : BaireSpace (sp13) :=
  propLogic58 _ _ _ fact1272 fact1470 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1472 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1473 : T0Space (sp13) :=
  propLogic58 _ _ _ fact222 fact1472 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1474 : TopologyByExample.TDSpace (sp9) :=
  propLogic40 _ _ fact393 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1475 : ¬(T1Space (sp9)) :=
  have h3474 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3474
  have h3475 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3475
  have h3473 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3473
  have _h3472 : Nonempty (sp36) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1476 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have h3480 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3480
  have h3481 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3481
  have h3479 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3479
  have _h3478 : Nonempty (sp36) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1477 : ¬(T2Space (sp9)) :=
  have h3486 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3486
  have h3487 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3487
  have h3485 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3485
  have _h3484 : Nonempty (sp36) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1478 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic43 _ _ fact401 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1479 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic43 _ _ fact403 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1480 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic43 _ _ fact405 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1481 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic65 _ _ fact406 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1482 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic66 _ _ _ fact407 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1483 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic43 _ _ fact408 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1484 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic43 _ _ fact409 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1485 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic40 _ _ fact411 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1486 : ¬(CompactSpace (sp9)) :=
  propLogic43 _ _ fact412 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1487 : LocallyCompactSpace (sp9) :=
  propLogic40 _ _ fact414 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1488 : ¬(PrespectralSpace (sp9)) :=
  propLogic43 _ _ fact415 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1489 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic40 _ _ fact418 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1490 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic43 _ _ fact419 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp9)) :=
  have h3518 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3518
  have h3519 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3519
  have h3517 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3517
  have _h3516 : Nonempty (sp36) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1492 : ¬(Finite (sp9)) :=
  propLogic43 _ _ fact421 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1493 : ¬(Countable (sp9)) :=
  propLogic43 _ _ fact422 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1494 : ¬(FirstCountableTopology (sp9)) :=
  propLogic43 _ _ fact424 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1495 : ¬(SecondCountableTopology (sp9)) :=
  propLogic43 _ _ fact426 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1496 : BaireSpace (sp9) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1497 : T0Space (sp9) :=
  propLogic40 _ _ fact430 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1498 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have h3536 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3537 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3536
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3537
  have h3538 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3536
    let h_uncountable := h3537
    exact (inferInstance))
  let : Infinite ℝ := h3538
  have _h3535 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3536
    let h_uncountable := h3537
    let h_infinite := h3538
    exact (inferInstance))
  have _h3539 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1499 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic59 _ _ _ fact1498 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1500 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have h3545 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3546 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3545
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3546
  have h3547 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3545
    let h_uncountable := h3546
    exact (inferInstance))
  let : Infinite ℝ := h3547
  have _h3544 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3545
    let h_uncountable := h3546
    let h_infinite := h3547
    exact (inferInstance))
  have _h3548 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact266 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1501 : ¬(T1Space (sp37)) :=
  propLogic59 _ _ _ fact1500 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1502 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have h3554 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3555 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3554
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3555
  have h3556 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3554
    let h_uncountable := h3555
    exact (inferInstance))
  let : Infinite ℝ := h3556
  have _h3553 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3554
    let h_uncountable := h3555
    let h_infinite := h3556
    exact (inferInstance))
  have _h3557 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact58 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1503 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic59 _ _ _ fact1502 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1504 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have h3563 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3564 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3563
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3564
  have h3565 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3563
    let h_uncountable := h3564
    exact (inferInstance))
  let : Infinite ℝ := h3565
  have _h3562 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3563
    let h_uncountable := h3564
    let h_infinite := h3565
    exact (inferInstance))
  have _h3566 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact62 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1505 : ¬(T2Space (sp37)) :=
  propLogic59 _ _ _ fact1504 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1506 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared03.fact41 Shared03.fact260 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1507 : TopologyByExample.DSpace (sp37) :=
  propLogic58 _ _ _ fact180 fact1506 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1508 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have h3576 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3577 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3576
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3577
  have h3578 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3576
    let h_uncountable := h3577
    exact (inferInstance))
  let : Infinite ℝ := h3578
  have _h3575 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3576
    let h_uncountable := h3577
    let h_infinite := h3578
    exact (inferInstance))
  have _h3579 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact42 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1509 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic59 _ _ _ fact1508 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1510 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have h3585 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3586 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3585
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3586
  have h3587 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3585
    let h_uncountable := h3586
    exact (inferInstance))
  let : Infinite ℝ := h3587
  have _h3584 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3585
    let h_uncountable := h3586
    let h_infinite := h3587
    exact (inferInstance))
  have _h3588 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1511 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic59 _ _ _ fact1510 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1512 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1513 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1514 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1515 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1516 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared03.fact52 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1517 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic58 _ _ _ fact196 fact1516 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1518 : ¬(CompactSpace (sp37)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1519 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared03.fact51 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1520 : LocallyCompactSpace (sp37) :=
  propLogic58 _ _ _ fact201 fact1519 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1521 : ¬(PrespectralSpace (sp37)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1522 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared03.fact47 Shared03.fact250 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1523 : TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact1522 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1524 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic58 _ _ _ fact242 fact1523 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1525 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1526 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1527 : ¬(Finite (sp37)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1528 : ¬(Countable (sp37)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1529 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h3627 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ Shared03.fact38 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1530 : ¬(FirstCountableTopology (sp37)) :=
  propLogic59 _ _ _ fact1529 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1531 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h3632 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ Shared03.fact56 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1532 : ¬(SecondCountableTopology (sp37)) :=
  propLogic59 _ _ _ fact1531 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1533 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  have h3638 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3639 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3638
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3639
  have h3640 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3638
    let h_uncountable := h3639
    exact (inferInstance))
  let : Infinite ℝ := h3640
  have _h3637 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3638
    let h_uncountable := h3639
    let h_infinite := h3640
    exact (inferInstance))
  have _h3641 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared03.fact46 Shared03.fact254 Shared03.fact259 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1534 : BaireSpace (sp37) :=
  propLogic58 _ _ _ fact1272 fact1533 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1535 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ _ Shared03.fact61 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1536 : T0Space (sp37) :=
  propLogic58 _ _ _ fact222 fact1535 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1537 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic40 _ _ Shared03.fact59 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℝ)))
private theorem fact1538 : TopologyByExample.TDSpace (sp40) :=
  propLogic57 _ _ _ fact171 fact1537 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1539 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h3655 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3656 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3655
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3656
  have h3657 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3655
    let h_uncountable := h3656
    exact (inferInstance))
  let : Infinite ℝ := h3657
  have _h3654 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3655
    let h_uncountable := h3656
    let h_infinite := h3657
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
private theorem fact1540 : ¬(T1Space (sp40)) :=
  propLogic44 _ _ _ fact1539 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1541 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h3663 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3664 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3663
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3664
  have h3665 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3663
    let h_uncountable := h3664
    exact (inferInstance))
  let : Infinite ℝ := h3665
  have _h3662 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3663
    let h_uncountable := h3664
    let h_infinite := h3665
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℝ)))
private theorem fact1542 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic44 _ _ _ fact1541 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1543 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h3671 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3672 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3671
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3672
  have h3673 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3671
    let h_uncountable := h3672
    exact (inferInstance))
  let : Infinite ℝ := h3673
  have _h3670 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3671
    let h_uncountable := h3672
    let h_infinite := h3673
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
private theorem fact1544 : ¬(T2Space (sp40)) :=
  propLogic44 _ _ _ fact1543 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1545 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic40 _ _ Shared03.fact41 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℝ)))
private theorem fact1546 : TopologyByExample.DSpace (sp40) :=
  propLogic57 _ _ _ fact180 fact1545 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1547 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic43 _ _ Shared03.fact42 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℝ)))
private theorem fact1548 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic44 _ _ _ fact1547 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1549 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic43 _ _ Shared03.fact43 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℝ)))
private theorem fact1550 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic44 _ _ _ fact1549 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1551 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic43 _ _ Shared03.fact39 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℝ)))
private theorem fact1552 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic44 _ _ _ fact1551 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1553 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic43 _ _ Shared03.fact60 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℝ)))
private theorem fact1554 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic44 _ _ _ fact1553 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1555 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic43 _ _ Shared03.fact45 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℝ)))
private theorem fact1556 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic44 _ _ _ fact1555 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1557 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic43 _ _ Shared03.fact44 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℝ)))
private theorem fact1558 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic44 _ _ _ fact1557 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1559 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic40 _ _ Shared03.fact52 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℝ)))
private theorem fact1560 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic57 _ _ _ fact196 fact1559 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1561 : ¬(CompactSpace (sp40)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1562 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic40 _ _ Shared03.fact51 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℝ)))
private theorem fact1563 : LocallyCompactSpace (sp40) :=
  propLogic57 _ _ _ fact201 fact1562 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1564 : ¬(PrespectralSpace (sp40)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1565 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic40 _ _ Shared03.fact48 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℝ)))
private theorem fact1566 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic57 _ _ _ fact242 fact1565 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1567 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1568 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h3725 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3726 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3725
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3726
  have h3727 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3725
    let h_uncountable := h3726
    exact (inferInstance))
  let : Infinite ℝ := h3727
  have _h3724 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h3725
    let h_uncountable := h3726
    let h_infinite := h3727
    exact (inferInstance))
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
private theorem fact1569 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic44 _ _ _ fact1568 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1570 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic43 _ _ Shared03.fact57 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℝ)))
private theorem fact1571 : ¬(Finite (sp40)) :=
  propLogic44 _ _ _ fact1570 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1572 : ¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic43 _ _ Shared03.fact55 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℝ)))
private theorem fact1573 : ¬(Countable (sp40)) :=
  propLogic44 _ _ _ fact1572 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1574 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic43 _ _ Shared03.fact38 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
private theorem fact1575 : ¬(FirstCountableTopology (sp40)) :=
  propLogic44 _ _ _ fact1574 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1576 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic43 _ _ Shared03.fact56 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
private theorem fact1577 : ¬(SecondCountableTopology (sp40)) :=
  propLogic44 _ _ _ fact1576 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1578 : BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic40 _ _ Shared03.fact46 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℝ)))
private theorem fact1579 : BaireSpace (sp40) :=
  propLogic57 _ _ _ fact1272 fact1578 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1580 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic40 _ _ Shared03.fact61 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
private theorem fact1581 : T0Space (sp40) :=
  propLogic57 _ _ _ fact222 fact1580 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1582 : TopologyByExample.TDSpace (sp64) :=
  propLogic57 _ _ _ fact171 Shared03.fact59 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1583 : T1Space (sp64) :=
  propLogic57 _ _ _ fact253 Shared03.fact40 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1584 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact58 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1585 : ¬(T2Space (sp64)) :=
  propLogic44 _ _ _ Shared03.fact62 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1586 : TopologyByExample.DSpace (sp64) :=
  propLogic57 _ _ _ fact180 Shared03.fact41 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1587 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact42 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1588 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact43 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1589 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic44 _ _ _ Shared03.fact39 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1590 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact60 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1591 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact45 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1592 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact44 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1593 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic57 _ _ _ fact196 Shared03.fact52 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1594 : ¬(CompactSpace (sp64)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1595 : LocallyCompactSpace (sp64) :=
  propLogic57 _ _ _ fact201 Shared03.fact51 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1596 : ¬(PrespectralSpace (sp64)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1597 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic57 _ _ _ fact242 Shared03.fact48 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1598 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1599 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact64 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1600 : ¬(Finite (sp64)) :=
  propLogic44 _ _ _ Shared03.fact57 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1601 : ¬(Countable (sp64)) :=
  propLogic44 _ _ _ Shared03.fact55 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1602 : ¬(FirstCountableTopology (sp64)) :=
  propLogic44 _ _ _ Shared03.fact38 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1603 : ¬(SecondCountableTopology (sp64)) :=
  propLogic44 _ _ _ Shared03.fact56 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1604 : BaireSpace (sp64) :=
  propLogic57 _ _ _ fact1272 Shared03.fact46 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1605 : T0Space (sp64) :=
  propLogic57 _ _ _ fact222 Shared03.fact61 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1606 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact265 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1607 : ¬(T1Space (sp58)) :=
  propLogic44 _ _ _ Shared03.fact266 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1608 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact262 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1609 : ¬(T2Space (sp58)) :=
  propLogic44 _ _ _ Shared03.fact267 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1610 : TopologyByExample.DSpace (sp58) :=
  propLogic57 _ _ _ fact180 Shared03.fact260 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1611 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic57 _ _ _ fact259 Shared03.fact259 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1612 : TopologyByExample.SoberSpace (sp58) :=
  propLogic57 _ _ _ fact258 Shared03.fact258 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1613 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic46 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1614 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic46 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1615 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic46 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1616 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic46 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1617 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic57 _ _ _ fact196 Shared03.fact255 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1618 : ¬(CompactSpace (sp58)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1619 : LocallyCompactSpace (sp58) :=
  propLogic57 _ _ _ fact201 Shared03.fact254 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1620 : ¬(PrespectralSpace (sp58)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1621 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic57 _ _ _ fact242 Shared03.fact251 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1622 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1623 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic46 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1624 : ¬(Finite (sp58)) :=
  propLogic46 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1625 : ¬(Countable (sp58)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1626 : ¬(FirstCountableTopology (sp58)) :=
  propLogic44 _ _ _ Shared03.fact245 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1627 : ¬(SecondCountableTopology (sp58)) :=
  propLogic44 _ _ _ Shared03.fact264 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1628 : BaireSpace (sp58) :=
  propLogic57 _ _ _ fact1272 Shared03.fact249 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1629 : T0Space (sp58) :=
  propLogic57 _ _ _ fact222 Shared03.fact257 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1630 : TopologyByExample.TDSpace (sp42) :=
  propLogic40 _ _ fact1582 («conditional_rule.open-extension-t-d» (X := (sp64)))
private theorem fact1631 : ¬(T1Space (sp42)) :=
  have h3855 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3855
  have h3856 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3856
  have h3854 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3854
  have _h3853 : Nonempty (sp64) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact1632 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have h3861 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3861
  have h3862 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3862
  have h3860 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3860
  have _h3859 : Nonempty (sp64) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact1633 : ¬(T2Space (sp42)) :=
  have h3867 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3867
  have h3868 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3868
  have h3866 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3866
  have _h3865 : Nonempty (sp64) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact1634 : TopologyByExample.DSpace (sp42) :=
  propLogic40 _ _ fact1586 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact1635 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic43 _ _ fact1587 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact1636 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic43 _ _ fact1588 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact1637 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic43 _ _ fact1589 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact1638 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic43 _ _ fact1590 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact1639 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic43 _ _ fact1591 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact1640 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic43 _ _ fact1592 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact1641 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic40 _ _ fact1593 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact1642 : CompactSpace (sp42) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact1643 : LocallyCompactSpace (sp42) :=
  propLogic40 _ _ fact1595 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact1644 : ¬(PrespectralSpace (sp42)) :=
  propLogic43 _ _ fact1596 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact1645 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic40 _ _ fact1597 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact1646 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic43 _ _ fact1598 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact1647 : ¬(ZeroDimensionalSpace (sp42)) :=
  have h3899 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3899
  have h3900 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3900
  have h3898 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h3898
  have _h3897 : Nonempty (sp64) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1648 : ¬(Finite (sp42)) :=
  propLogic43 _ _ fact1600 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact1649 : ¬(Countable (sp42)) :=
  propLogic43 _ _ fact1601 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact1650 : ¬(FirstCountableTopology (sp42)) :=
  propLogic43 _ _ fact1602 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact1651 : ¬(SecondCountableTopology (sp42)) :=
  propLogic43 _ _ fact1603 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact1652 : BaireSpace (sp42) :=
  propLogic40 _ _ fact1604 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact1653 : T0Space (sp42) :=
  propLogic40 _ _ fact1605 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact1654 : TopologyByExample.TDSpace (sp1) :=
  propLogic40 _ _ fact597 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1655 : ¬(T1Space (sp1)) :=
  have h3918 : Nonempty (OnePoint ℚ) := inferInstance
  let : Nonempty (OnePoint ℚ) := h3918
  have _h3917 : Nonempty (sp19) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact1656 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have h3922 : Nonempty (OnePoint ℚ) := inferInstance
  let : Nonempty (OnePoint ℚ) := h3922
  have _h3921 : Nonempty (sp19) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact1657 : ¬(T2Space (sp1)) :=
  have h3926 : Nonempty (OnePoint ℚ) := inferInstance
  let : Nonempty (OnePoint ℚ) := h3926
  have _h3925 : Nonempty (sp19) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact1658 : TopologyByExample.DSpace (sp1) :=
  propLogic40 _ _ fact604 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1659 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic43 _ _ fact606 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1660 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic43 _ _ fact608 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1661 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic65 _ _ fact609 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1662 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic66 _ _ _ fact610 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1663 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic43 _ _ fact611 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1664 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic43 _ _ fact612 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1665 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic43 _ _ fact613 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1666 : CompactSpace (sp1) :=
  propLogic40 _ _ fact615 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1667 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic43 _ _ fact616 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1668 : ¬(PrespectralSpace (sp1)) :=
  propLogic43 _ _ fact617 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1669 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic43 _ _ fact619 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1670 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic43 _ _ fact620 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1671 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h3956 : Nonempty (OnePoint ℚ) := inferInstance
  let : Nonempty (OnePoint ℚ) := h3956
  have _h3955 : Nonempty (sp19) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1672 : ¬(Finite (sp1)) :=
  propLogic43 _ _ fact622 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1673 : Countable (sp1) :=
  propLogic40 _ _ fact624 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1674 : ¬(FirstCountableTopology (sp1)) :=
  propLogic43 _ _ fact625 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1675 : ¬(SecondCountableTopology (sp1)) :=
  propLogic43 _ _ fact626 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1676 : BaireSpace (sp1) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1677 : T0Space (sp1) :=
  propLogic40 _ _ fact629 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1678 : TopologyByExample.TDSpace (sp31) :=
  propLogic57 _ _ _ Shared00.fact145 fact1308 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1679 : T1Space (sp31) :=
  propLogic57 _ _ _ Shared00.fact141 fact1307 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1680 : TopologyByExample.KCSpace (sp31) :=
  propLogic57 _ _ _ Shared00.fact133 fact1311 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1681 : ¬(T2Space (sp31)) :=
  propLogic44 _ _ _ fact1318 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1682 : TopologyByExample.DSpace (sp31) :=
  propLogic57 _ _ _ Shared00.fact142 fact1320 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1683 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic57 _ _ _ Shared00.fact148 fact1324 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1684 : TopologyByExample.SoberSpace (sp31) :=
  propLogic57 _ _ _ Shared00.fact138 fact1326 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1685 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic46 _ _ _ Shared00.fact125 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1686 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic46 _ _ _ Shared00.fact146 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1687 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic46 _ _ _ Shared00.fact128 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1688 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic46 _ _ _ Shared00.fact127 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1689 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic46 _ _ _ Shared00.fact139 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1690 : ¬(CompactSpace (sp31)) :=
  propLogic46 _ _ _ Shared00.fact136 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1691 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic46 _ _ _ Shared00.fact124 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1692 : ¬(PrespectralSpace (sp31)) :=
  propLogic46 _ _ _ Shared00.fact137 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1693 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic57 _ _ _ Shared00.fact134 fact1348 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1694 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic46 _ _ _ Shared00.fact144 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1695 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic44 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1696 : ¬(Finite (sp31)) :=
  propLogic46 _ _ _ Shared00.fact143 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1697 : Countable (sp31) :=
  propLogic57 _ _ _ Shared00.fact140 fact1333 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1698 : ¬(FirstCountableTopology (sp31)) :=
  propLogic44 _ _ _ fact1328 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1699 : ¬(SecondCountableTopology (sp31)) :=
  propLogic44 _ _ _ fact1335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1700 : BaireSpace (sp31) :=
  propLogic57 _ _ _ Shared00.fact130 fact1362 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1701 : T0Space (sp31) :=
  propLogic57 _ _ _ Shared00.fact147 fact1364 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp60)))
private theorem fact1702 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact45 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1703 : TopologyByExample.TDSpace (sp8) :=
  propLogic58 _ _ _ fact171 fact1702 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1704 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h4025 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h4026 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4025
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h4026
  have _h4024 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4025
    let h_nonempty := h4026
    exact (inferInstance))
  have _h4027 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1705 : ¬(T1Space (sp8)) :=
  propLogic59 _ _ _ fact1704 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1706 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h4033 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h4034 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4033
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h4034
  have _h4032 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4033
    let h_nonempty := h4034
    exact (inferInstance))
  have _h4035 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic63 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1707 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic59 _ _ _ fact1706 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1708 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h4041 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h4042 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4041
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h4042
  have _h4040 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4041
    let h_nonempty := h4042
    exact (inferInstance))
  have _h4043 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1709 : ¬(T2Space (sp8)) :=
  propLogic59 _ _ _ fact1708 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1710 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h4049 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h4050 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4049
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h4050
  have _h4048 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4049
    let h_nonempty := h4050
    exact (inferInstance))
  have _h4051 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1711 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic59 _ _ _ fact1710 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1712 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h4057 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h4058 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4057
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h4058
  have _h4056 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4057
    let h_nonempty := h4058
    exact (inferInstance))
  have _h4059 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1713 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic59 _ _ _ fact1712 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1714 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h4065 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h4066 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4065
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h4066
  have _h4064 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4065
    let h_nonempty := h4066
    exact (inferInstance))
  have _h4067 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1715 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic59 _ _ _ fact1714 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1716 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic60 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1717 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic60 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1718 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic60 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1719 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic60 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1720 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1721 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic58 _ _ _ fact196 fact1720 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1722 : ¬(CompactSpace (sp8)) :=
  propLogic60 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1723 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1724 : LocallyCompactSpace (sp8) :=
  propLogic58 _ _ _ fact201 fact1723 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1725 : ¬(PrespectralSpace (sp8)) :=
  propLogic60 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1726 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h4093 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h4094 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4093
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h4094
  have _h4092 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4093
    let h_nonempty := h4094
    exact (inferInstance))
  have _h4095 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1727 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic59 _ _ _ fact1726 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1728 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic60 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1729 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic60 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1730 : ¬(Finite (sp8)) :=
  propLogic60 _ _ _ fact212 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1731 : ¬(Countable (sp8)) :=
  propLogic60 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1732 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact41 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1733 : FirstCountableTopology (sp8) :=
  propLogic58 _ _ _ fact841 fact1732 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1734 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h4112 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1735 : ¬(SecondCountableTopology (sp8)) :=
  propLogic59 _ _ _ fact1734 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1736 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have h4118 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h4119 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4118
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h4119
  have _h4117 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h4118
    let h_nonempty := h4119
    exact (inferInstance))
  have _h4120 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared00.fact21 Shared03.fact20 Shared03.fact22 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1737 : BaireSpace (sp8) :=
  propLogic58 _ _ _ fact1272 fact1736 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1738 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1739 : T0Space (sp8) :=
  propLogic58 _ _ _ fact222 fact1738 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1740 : TopologyByExample.TDSpace (sp45) :=
  propLogic57 _ _ _ fact171 Shared00.fact45 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1741 : ¬(T1Space (sp45)) :=
  propLogic44 _ _ _ Shared00.fact46 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1742 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic44 _ _ _ Shared00.fact43 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1743 : ¬(T2Space (sp45)) :=
  propLogic44 _ _ _ Shared00.fact47 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1744 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic44 _ _ _ Shared00.fact37 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1745 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic44 _ _ _ Shared00.fact42 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1746 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic44 _ _ _ Shared00.fact44 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1747 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic46 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1748 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic44 _ _ _ Shared00.fact39 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1749 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic46 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1750 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic46 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1751 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic57 _ _ _ fact196 Shared00.fact35 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1752 : ¬(CompactSpace (sp45)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1753 : LocallyCompactSpace (sp45) :=
  propLogic57 _ _ _ fact201 Shared00.fact34 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1754 : ¬(PrespectralSpace (sp45)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1755 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic57 _ _ _ fact242 Shared00.fact24 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1756 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1757 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic44 _ _ _ Shared00.fact48 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1758 : ¬(Finite (sp45)) :=
  propLogic44 _ _ _ Shared00.fact40 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1759 : ¬(Countable (sp45)) :=
  propLogic44 _ _ _ Shared00.fact36 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1760 : FirstCountableTopology (sp45) :=
  propLogic57 _ _ _ fact841 Shared00.fact41 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1761 : ¬(SecondCountableTopology (sp45)) :=
  propLogic44 _ _ _ Shared00.fact31 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1762 : BaireSpace (sp45) :=
  propLogic57 _ _ _ fact1272 Shared00.fact21 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1763 : T0Space (sp45) :=
  propLogic57 _ _ _ fact222 Shared00.fact38 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1764 : TopologyByExample.ScatteredSpace (sp46) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1765 : T0Space (sp46) :=
  propLogic0 _ _ fact1764 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp46)))
private theorem fact1766 : AlexandrovDiscrete (sp46) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1767 : TopologyByExample.TDSpace (sp46) :=
  propLogic9 _ _ _ fact1765 fact1766 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (sp46)))
private theorem fact1768 : PreirreducibleSpace (sp46) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1769 : ∀ S : Set (Set (sp46)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact1768 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (sp46)))
private theorem fact1770 : ¬(Countable (sp46)) :=
  have h4187 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h4187
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h4187
    exact (not_countable))
private theorem fact1771 : ¬(DiscreteTopology (sp46)) :=
  propLogic8 _ _ _ fact1769 fact1770 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (sp46)) (h1 := h1))
private theorem fact1772 : ¬(T1Space (sp46)) :=
  propLogic18 _ _ _ fact1766 fact1771 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp46)))
private theorem fact1773 : FirstCountableTopology (sp46) :=
  propLogic0 _ _ fact1766 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp46)))
private theorem fact1774 : ¬(Finite (sp46)) :=
  have h4197 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h4197
  have h4198 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h4197
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h4198
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h4197
    let h_infinite := h4198
    exact (Infinite.not_finite))
private theorem fact1775 : ¬(Subsingleton (sp46)) :=
  propLogic10 _ _ fact1774 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp46)))
private theorem fact1776 : ¬(T2Space (sp46)) :=
  propLogic18 _ _ _ fact1768 fact1775 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp46)))
private theorem fact1777 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp46)) :=
  propLogic18 _ _ _ fact1773 fact1776 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp46)))
private theorem fact1778 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic5 _ _ fact1777 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp46)))
private theorem fact1779 : TopologyByExample.DSpace (sp46) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
private theorem fact1780 : TopologyByExample.BSpace (sp46) :=
  propLogic0 _ _ fact1766 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (sp46)))
private theorem fact1781 : TopologyByExample.CSpace (sp46) :=
  propLogic0 _ _ fact1780 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp46)))
private theorem fact1782 : TopologyByExample.SoberSpace (sp46) :=
  propLogic17 _ _ _ fact1781 fact1779 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp46)))
private theorem fact1783 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic0 _ _ fact1782 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp46)))
private theorem fact1784 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic17 _ _ _ fact1781 fact1779 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp46)))
private theorem fact1785 : LocallyCompactSpace (sp46) :=
  propLogic0 _ _ fact1766 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp46)))
private theorem fact1786 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic4 _ _ fact1785 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp46)))
private theorem fact1787 : ¬(LindelofSpace (sp46)) :=
  have h4220 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h4220
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h4220
    exact (TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology))
private theorem fact1788 : ¬(SigmaCompactSpace (sp46)) :=
  propLogic10 _ _ fact1787 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (sp46)))
private theorem fact1789 : ¬(CompactSpace (sp46)) :=
  propLogic5 _ _ fact1788 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp46)))
private theorem fact1790 : PrespectralSpace (sp46) :=
  propLogic0 _ _ fact1780 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp46)))
private theorem fact1791 : TopologyByExample.CoherentSpace (sp46) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
private theorem fact1792 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic116 _ _ _ _ fact1766 fact1779 fact1774 (fun _ _ _ ↦ «conditional_rule.noetherian-alexandrov-d-space-implies-finite» (X := (sp46)))
private theorem fact1793 : LocallyConnectedSpace (sp46) :=
  propLogic0 _ _ fact1768 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp46)))
private theorem fact1794 : ¬(TopologyByExample.CountablyMetacompactSpace (sp46)) :=
  have h4233 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h4233
  have h4234 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h4233
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h4234
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h4233
    let h_infinite := h4234
    exact (TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite))
private theorem fact1795 : ¬(TopologyByExample.CountablyParacompactSpace (sp46)) :=
  propLogic10 _ _ fact1794 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (sp46)))
private theorem fact1796 : ¬(PerfectlyNormalSpace (sp46)) :=
  propLogic10 _ _ fact1795 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (sp46)))
private theorem fact1797 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic18 _ _ _ fact1793 fact1796 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp46)))
private theorem fact1798 : ¬(SecondCountableTopology (sp46)) :=
  propLogic10 _ _ fact1787 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (sp46)))
private theorem fact1799 : BaireSpace (sp46) :=
  propLogic4 _ _ fact1764 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp46)))
private theorem fact1800 : TopologyByExample.TDSpace (sp4) :=
  propLogic40 _ _ fact916 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1801 : ¬(T1Space (sp4)) :=
  have h4247 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4247
  have h4248 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4248
  have h4246 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4246
  have _h4245 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1802 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have h4253 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4253
  have h4254 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4254
  have h4252 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4252
  have _h4251 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1803 : ¬(T2Space (sp4)) :=
  have h4259 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4259
  have h4260 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4260
  have h4258 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4258
  have _h4257 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1804 : TopologyByExample.DSpace (sp4) :=
  propLogic40 _ _ fact924 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1805 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic43 _ _ fact926 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1806 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic43 _ _ fact928 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1807 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic65 _ _ fact929 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1808 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic66 _ _ _ fact930 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1809 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic43 _ _ fact931 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1810 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic43 _ _ fact932 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1811 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic40 _ _ fact934 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1812 : ¬(CompactSpace (sp4)) :=
  propLogic43 _ _ fact935 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1813 : LocallyCompactSpace (sp4) :=
  propLogic40 _ _ fact937 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1814 : ¬(PrespectralSpace (sp4)) :=
  propLogic43 _ _ fact938 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1815 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic43 _ _ fact940 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1816 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic43 _ _ fact941 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1817 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h4291 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4291
  have h4292 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4292
  have h4290 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4290
  have _h4289 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1818 : ¬(Finite (sp4)) :=
  propLogic43 _ _ fact943 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1819 : ¬(Countable (sp4)) :=
  propLogic43 _ _ fact944 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1820 : FirstCountableTopology (sp4) :=
  propLogic40 _ _ fact946 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1821 : SecondCountableTopology (sp4) :=
  propLogic40 _ _ fact948 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1822 : BaireSpace (sp4) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1823 : T0Space (sp4) :=
  propLogic40 _ _ fact952 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1824 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic43 _ _ fact953 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact1825 : ¬(T1Space (sp27)) :=
  have h4311 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4311
  have h4312 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4312
  have h4310 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4310
  have _h4309 : Nonempty (sp56) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1826 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have h4317 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4317
  have h4318 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4318
  have h4316 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4316
  have _h4315 : Nonempty (sp56) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1827 : ¬(T2Space (sp27)) :=
  have h4323 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4323
  have h4324 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4324
  have h4322 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4322
  have _h4321 : Nonempty (sp56) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1828 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic43 _ _ fact957 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1829 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic43 _ _ fact958 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1830 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic43 _ _ fact959 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1831 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic65 _ _ fact960 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1832 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic66 _ _ _ fact961 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1833 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic43 _ _ fact962 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1834 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic43 _ _ fact963 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1835 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic40 _ _ fact964 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1836 : ¬(CompactSpace (sp27)) :=
  propLogic43 _ _ fact965 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1837 : LocallyCompactSpace (sp27) :=
  propLogic40 _ _ fact966 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1838 : ¬(PrespectralSpace (sp27)) :=
  propLogic43 _ _ fact967 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1839 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic40 _ _ fact968 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1840 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic43 _ _ fact969 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1841 : ¬(ZeroDimensionalSpace (sp27)) :=
  have h4355 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4355
  have h4356 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4356
  have h4354 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4354
  have _h4353 : Nonempty (sp56) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1842 : ¬(Finite (sp27)) :=
  propLogic43 _ _ fact971 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1843 : ¬(Countable (sp27)) :=
  propLogic43 _ _ fact972 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1844 : FirstCountableTopology (sp27) :=
  propLogic40 _ _ fact973 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1845 : SecondCountableTopology (sp27) :=
  propLogic40 _ _ fact974 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1846 : BaireSpace (sp27) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1847 : T0Space (sp27) :=
  propLogic40 _ _ fact976 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1848 : TopologyByExample.TDSpace (sp51) :=
  propLogic57 _ _ _ fact171 Shared01.fact223 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1849 : ¬(T1Space (sp51)) :=
  propLogic44 _ _ _ Shared01.fact224 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1850 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact217 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1851 : ¬(T2Space (sp51)) :=
  propLogic44 _ _ _ Shared01.fact225 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1852 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact214 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1853 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact221 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1854 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact222 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1855 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic46 _ _ _ fact187 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1856 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic46 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1857 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic46 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1858 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic46 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1859 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic57 _ _ _ fact196 Shared01.fact212 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1860 : ¬(CompactSpace (sp51)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1861 : LocallyCompactSpace (sp51) :=
  propLogic57 _ _ _ fact201 Shared01.fact211 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1862 : ¬(PrespectralSpace (sp51)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1863 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic57 _ _ _ fact242 Shared01.fact208 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1864 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1865 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact227 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1866 : ¬(Finite (sp51)) :=
  propLogic44 _ _ _ Shared01.fact215 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1867 : ¬(Countable (sp51)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1868 : FirstCountableTopology (sp51) :=
  propLogic57 _ _ _ fact841 Shared01.fact216 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1869 : SecondCountableTopology (sp51) :=
  propLogic57 _ _ _ fact909 Shared01.fact219 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1870 : BaireSpace (sp51) :=
  propLogic57 _ _ _ fact1272 Shared01.fact205 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1871 : T0Space (sp51) :=
  propLogic57 _ _ _ fact222 Shared01.fact220 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1872 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic43 _ _ fact1002 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1873 : ¬(T1Space (sp7)) :=
  have h4423 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4423
  have h4424 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4424
  have h4422 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4422
  have _h4421 : Nonempty (sp33) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1874 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have h4429 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4429
  have h4430 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4430
  have h4428 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4428
  have _h4427 : Nonempty (sp33) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1875 : ¬(T2Space (sp7)) :=
  have h4435 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4435
  have h4436 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4436
  have h4434 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4434
  have _h4433 : Nonempty (sp33) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1876 : TopologyByExample.DSpace (sp7) :=
  propLogic40 _ _ fact1010 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1877 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic43 _ _ fact1012 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1878 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic43 _ _ fact1014 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1879 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic65 _ _ fact1015 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1880 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic66 _ _ _ fact1016 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1881 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic43 _ _ fact1017 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1882 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic43 _ _ fact1018 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1883 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic40 _ _ fact1020 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1884 : ¬(CompactSpace (sp7)) :=
  propLogic43 _ _ fact1021 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1885 : LocallyCompactSpace (sp7) :=
  propLogic40 _ _ fact1023 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1886 : ¬(PrespectralSpace (sp7)) :=
  propLogic43 _ _ fact1024 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1887 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic40 _ _ fact1027 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1888 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ fact1028 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1889 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h4467 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4467
  have h4468 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4468
  have h4466 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4466
  have _h4465 : Nonempty (sp33) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1890 : ¬(Finite (sp7)) :=
  propLogic43 _ _ fact1030 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1891 : ¬(Countable (sp7)) :=
  propLogic43 _ _ fact1031 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1892 : FirstCountableTopology (sp7) :=
  propLogic40 _ _ fact1033 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1893 : SecondCountableTopology (sp7) :=
  propLogic40 _ _ fact1035 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1894 : BaireSpace (sp7) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1895 : T0Space (sp7) :=
  propLogic40 _ _ fact1039 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1896 : TopologyByExample.TDSpace (sp38) :=
  propLogic40 _ _ fact1084 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1897 : ¬(T1Space (sp38)) :=
  have h4487 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4487
  have h4488 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4488
  have h4486 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4486
  have _h4485 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1898 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have h4493 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4493
  have h4494 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4494
  have h4492 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4492
  have _h4491 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1899 : ¬(T2Space (sp38)) :=
  have h4499 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4499
  have h4500 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4500
  have h4498 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4498
  have _h4497 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1900 : TopologyByExample.DSpace (sp38) :=
  propLogic40 _ _ fact1088 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1901 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic43 _ _ fact1089 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1902 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic43 _ _ fact1090 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1903 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic65 _ _ fact1091 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1904 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic66 _ _ _ fact1092 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1905 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic43 _ _ fact1093 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1906 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic43 _ _ fact1094 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1907 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic40 _ _ fact1095 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1908 : ¬(CompactSpace (sp38)) :=
  propLogic43 _ _ fact1096 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1909 : LocallyCompactSpace (sp38) :=
  propLogic40 _ _ fact1097 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1910 : ¬(PrespectralSpace (sp38)) :=
  propLogic43 _ _ fact1098 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1911 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic40 _ _ fact1099 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1912 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic43 _ _ fact1100 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1913 : ¬(ZeroDimensionalSpace (sp38)) :=
  have h4531 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4531
  have h4532 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4532
  have h4530 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4530
  have _h4529 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1914 : ¬(Finite (sp38)) :=
  propLogic43 _ _ fact1102 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1915 : ¬(Countable (sp38)) :=
  propLogic43 _ _ fact1103 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1916 : FirstCountableTopology (sp38) :=
  propLogic40 _ _ fact1104 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1917 : SecondCountableTopology (sp38) :=
  propLogic40 _ _ fact1105 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1918 : BaireSpace (sp38) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1919 : T0Space (sp38) :=
  propLogic40 _ _ fact1107 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1920 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1921 : ¬(T1Space (sp55)) :=
  propLogic44 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1922 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1923 : ¬(T2Space (sp55)) :=
  propLogic44 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1924 : TopologyByExample.DSpace (sp55) :=
  propLogic57 _ _ _ fact180 Shared03.fact175 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1925 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic57 _ _ _ fact259 Shared03.fact177 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1926 : TopologyByExample.SoberSpace (sp55) :=
  propLogic57 _ _ _ fact258 Shared03.fact176 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1927 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic44 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1928 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic46 _ _ _ fact189 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1929 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic46 _ _ _ fact191 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1930 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic46 _ _ _ fact193 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1931 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic57 _ _ _ fact196 Shared03.fact183 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1932 : ¬(CompactSpace (sp55)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1933 : LocallyCompactSpace (sp55) :=
  propLogic57 _ _ _ fact201 Shared03.fact174 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1934 : ¬(PrespectralSpace (sp55)) :=
  propLogic46 _ _ _ fact204 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1935 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic57 _ _ _ fact242 Shared03.fact180 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1936 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic46 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1937 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1938 : ¬(Finite (sp55)) :=
  propLogic44 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1939 : ¬(Countable (sp55)) :=
  propLogic46 _ _ _ fact214 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1940 : FirstCountableTopology (sp55) :=
  propLogic57 _ _ _ fact841 Shared03.fact187 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1941 : SecondCountableTopology (sp55) :=
  propLogic57 _ _ _ fact909 Shared03.fact186 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1942 : BaireSpace (sp55) :=
  propLogic57 _ _ _ fact1272 Shared03.fact178 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1943 : T0Space (sp55) :=
  propLogic57 _ _ _ fact222 Shared03.fact169 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1944 : TopologyByExample.TDSpace (sp59) :=
  propLogic70 _ _ fact171 («conditional_rule.closed-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1945 : ¬(T1Space (sp59)) :=
  have h4598 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4598
  have h4599 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4599
  have _h4597 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1946 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have h4603 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4603
  have h4604 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4604
  have _h4602 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1947 : ¬(T2Space (sp59)) :=
  have h4608 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4608
  have h4609 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4609
  have _h4607 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1948 : TopologyByExample.DSpace (sp59) :=
  propLogic70 _ _ fact180 («conditional_rule.closed-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1949 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic70 _ _ fact259 («conditional_rule.closed-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1950 : TopologyByExample.SoberSpace (sp59) :=
  propLogic70 _ _ fact258 («conditional_rule.closed-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1951 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic48 _ _ fact187 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℝ × ℝ)))
private theorem fact1952 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic71 _ _ _ fact189 («conditional_rule.closed-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1953 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic69 _ _ fact191 («conditional_rule.closed-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1954 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic69 _ _ fact193 («conditional_rule.closed-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1955 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic70 _ _ fact196 («conditional_rule.closed-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1956 : ¬(CompactSpace (sp59)) :=
  propLogic69 _ _ fact199 («conditional_rule.closed-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1957 : LocallyCompactSpace (sp59) :=
  propLogic70 _ _ fact201 («conditional_rule.closed-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1958 : ¬(PrespectralSpace (sp59)) :=
  propLogic69 _ _ fact204 («conditional_rule.closed-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1959 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic70 _ _ fact242 («conditional_rule.closed-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1960 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic69 _ _ fact208 («conditional_rule.closed-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1961 : ¬(ZeroDimensionalSpace (sp59)) :=
  have h4639 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4639
  have h4640 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4640
  have _h4638 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1962 : ¬(Finite (sp59)) :=
  propLogic69 _ _ fact212 («conditional_rule.closed-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1963 : ¬(Countable (sp59)) :=
  propLogic69 _ _ fact214 («conditional_rule.closed-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1964 : FirstCountableTopology (sp59) :=
  propLogic70 _ _ fact841 («conditional_rule.closed-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1965 : SecondCountableTopology (sp59) :=
  propLogic70 _ _ fact909 («conditional_rule.closed-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1966 : BaireSpace (sp59) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1967 : T0Space (sp59) :=
  propLogic70 _ _ fact222 («conditional_rule.closed-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1968 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic69 _ _ fact1108 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1969 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic69 _ _ fact1112 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1970 : ¬(T1Space (sp3)) :=
  propLogic10 _ _ fact1969 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp3)))
private theorem fact1971 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic69 _ _ fact1113 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1972 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic5 _ _ fact1971 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1973 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic45 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1974 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have h4671 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4671
  have h4672 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4672
  have h4670 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h4670
  have _h4669 : Nonempty (sp56) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp56)))
private theorem fact1975 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic48 _ _ fact1974 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1976 : ¬(T2Space (sp3)) :=
  propLogic15 _ _ _ fact1973 fact1975 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1977 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic69 _ _ fact1114 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1978 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic48 _ _ fact1115 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1979 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic71 _ _ _ fact1116 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1980 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic69 _ _ fact1117 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1981 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic69 _ _ fact1118 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1982 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic70 _ _ fact1119 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1983 : CompactSpace (sp3) :=
  propLogic70 _ _ fact1120 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1984 : LocallyCompactSpace (sp3) :=
  propLogic70 _ _ fact1121 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1985 : ¬(PrespectralSpace (sp3)) :=
  propLogic69 _ _ fact1122 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1986 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic70 _ _ fact1123 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1987 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic69 _ _ fact1124 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1988 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic15 _ _ _ fact1984 fact1985 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp3)))
private theorem fact1989 : ¬(Finite (sp3)) :=
  propLogic69 _ _ fact1126 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1990 : ¬(Countable (sp3)) :=
  propLogic69 _ _ fact1127 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1991 : FirstCountableTopology (sp3) :=
  propLogic70 _ _ fact1128 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1992 : SecondCountableTopology (sp3) :=
  propLogic70 _ _ fact1129 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1993 : BaireSpace (sp3) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1994 : T0Space (sp3) :=
  propLogic70 _ _ fact1131 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1995 : TopologyByExample.TDSpace (sp61) :=
  propLogic70 _ _ fact171 («conditional_rule.open-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1996 : ¬(T1Space (sp61)) :=
  have h4716 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4716
  have h4717 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4717
  have _h4715 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1997 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have h4721 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4721
  have h4722 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4722
  have _h4720 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1998 : ¬(T2Space (sp61)) :=
  have h4726 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4726
  have h4727 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4727
  have _h4725 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1999 : TopologyByExample.DSpace (sp61) :=
  propLogic70 _ _ fact180 («conditional_rule.open-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact2000 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic70 _ _ fact259 («conditional_rule.open-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact2001 : TopologyByExample.SoberSpace (sp61) :=
  propLogic70 _ _ fact258 («conditional_rule.open-extension-sober» (X := (ℝ × ℝ)))
private theorem fact2002 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic69 _ _ fact187 («conditional_rule.open-extension-alexandrov» (X := (ℝ × ℝ)))
private theorem fact2003 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic69 _ _ fact189 («conditional_rule.open-extension-scott» (X := (ℝ × ℝ)))
private theorem fact2004 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic69 _ _ fact191 («conditional_rule.open-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact2005 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic69 _ _ fact193 («conditional_rule.open-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact2006 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic70 _ _ fact196 («conditional_rule.open-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact2007 : CompactSpace (sp61) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (ℝ × ℝ)))
private theorem fact2008 : LocallyCompactSpace (sp61) :=
  propLogic70 _ _ fact201 («conditional_rule.open-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact2009 : ¬(PrespectralSpace (sp61)) :=
  propLogic69 _ _ fact204 («conditional_rule.open-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact2010 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic70 _ _ fact242 («conditional_rule.open-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact2011 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic69 _ _ fact208 («conditional_rule.open-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact2012 : ¬(ZeroDimensionalSpace (sp61)) :=
  have h4757 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4757
  have h4758 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4758
  have _h4756 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact2013 : ¬(Finite (sp61)) :=
  propLogic69 _ _ fact212 («conditional_rule.open-extension-finite» (X := (ℝ × ℝ)))
private theorem fact2014 : ¬(Countable (sp61)) :=
  propLogic69 _ _ fact214 («conditional_rule.open-extension-countable» (X := (ℝ × ℝ)))
private theorem fact2015 : FirstCountableTopology (sp61) :=
  propLogic70 _ _ fact841 («conditional_rule.open-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact2016 : SecondCountableTopology (sp61) :=
  propLogic70 _ _ fact909 («conditional_rule.open-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact2017 : BaireSpace (sp61) :=
  propLogic70 _ _ fact1272 («conditional_rule.open-extension-baire» (X := (ℝ × ℝ)))
private theorem fact2018 : T0Space (sp61) :=
  propLogic70 _ _ fact222 («conditional_rule.open-extension-t0» (X := (ℝ × ℝ)))
private theorem fact2019 : ¬(T1Space (sp32)) :=
  have _h4773 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h4774 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact190 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2020 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h4777 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h4778 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact188 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2021 : ¬(T2Space (sp32)) :=
  have _h4781 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h4782 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact191 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2022 : TopologyByExample.SoberSpace (sp32) :=
  propLogic22 _ _ _ Shared03.fact238 Shared03.fact176 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2023 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic0 _ _ fact2022 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp32)))
private theorem fact2024 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h4789 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h4790 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact193 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2025 : ¬(Finite (sp32)) :=
  have _h4793 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h4794 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact185 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2026 : BaireSpace (sp32) :=
  have _h4797 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h4798 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic68 _ _ _ _ _ _ _ Shared03.fact218 Shared03.fact174 Shared03.fact177 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
-- 10000000000010000000000: sum(opc-rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact3, fact5, fact7, fact9, fact11, fact13, fact15, fact18, fact20, fact25, fact26, fact30, fact33, fact34, fact36, fact38, fact42, fact45, fact46, fact48, fact49, fact50, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4097 : Nat).testBit i.val) :=
  Core.mk_realises 4097 (dec_true fact3) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact18) (dec_false fact20) (dec_false fact25) (dec_false fact26) (dec_false fact30) (dec_true fact33) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact42) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4097 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact55, realises15⟩
-- 10001000000010000000000: sum(opc-rationals, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact57, fact59, fact61, fact62, fact65, fact67, fact69, fact70, fact71, fact72, fact73, fact74, fact76, fact77, fact78, fact80, fact81, fact82, fact83, fact85, fact86, fact87, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4113 : Nat).testBit i.val) :=
  Core.mk_realises 4113 (dec_true fact57) (dec_false fact59) (dec_false fact61) (dec_false fact62) (dec_true fact65) (dec_false fact67) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4113 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact90, realises17⟩
-- 11001000000010000000000: sum(opc-rationals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact92, fact94, fact96, fact97, fact99, fact101, fact103, fact104, fact105, fact106, fact107, fact108, fact110, fact111, fact112, fact114, fact115, fact116, fact117, fact119, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4115 : Nat).testBit i.val) :=
  Core.mk_realises 4115 (dec_true fact92) (dec_true fact94) (dec_false fact96) (dec_false fact97) (dec_true fact99) (dec_false fact101) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4115 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact124, realises18⟩
-- 00001110000010000000000: sum(spec-reals, product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact125, fact126, fact128, fact130, fact132, fact135, fact136, fact138, fact140, fact142, fact144, fact146, fact148, fact150, fact152, fact154, fact156, fact158, fact160, fact162, fact164, fact166, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208 : Nat).testBit i.val) :=
  Core.mk_realises 4208 (dec_false fact125) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_true fact132) (dec_true fact135) (dec_true fact136) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_true fact148) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact164) (dec_false fact166) (dec_false fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact170, realises21⟩
-- 10001000000101000000000: sum(plane, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact173, fact175, fact177, fact179, fact182, fact184, fact186, fact188, fact190, fact192, fact194, fact198, fact200, fact203, fact205, fact207, fact209, fact211, fact213, fact215, fact217, fact219, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10257 : Nat).testBit i.val) :=
  Core.mk_realises 10257 (dec_true fact173) (dec_false fact175) (dec_false fact177) (dec_false fact179) (dec_true fact182) (dec_false fact184) (dec_false fact186) (dec_false fact188) (dec_false fact190) (dec_false fact192) (dec_false fact194) (dec_true fact198) (dec_false fact200) (dec_true fact203) (dec_false fact205) (dec_false fact207) (dec_false fact209) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_false fact217) (dec_false fact219) (dec_false fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10257 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact224, realises30⟩
-- 00001000000000010000000: sum(plane, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (32784 : Nat).testBit i.val) :=
  Core.mk_realises 32784 (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32784 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact251, realises61⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact252, fact254, fact255, fact256, fact257, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact252) (dec_true fact254) (dec_true fact255) (dec_false fact256) (dec_true fact257) (dec_true fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact280, realises71⟩
-- 00001000000010010000000: open-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (36880 : Nat).testBit i.val) :=
  Core.mk_realises 36880 (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact304, realises78⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact328, realises80⟩
-- 00001110000010010000000: sum(spec-reals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) := ⟨fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (36976 : Nat).testBit i.val) :=
  Core.mk_realises 36976 (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_true fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)), inferInstance, fact352, realises83⟩
-- 00000000000101010000000: sum(plane, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact354, fact356, fact358, fact360, fact362, fact364, fact366, fact367, fact368, fact369, fact370, fact372, fact373, fact375, fact376, fact379, fact380, fact381, fact382, fact383, fact385, fact387, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43008 : Nat).testBit i.val) :=
  Core.mk_realises 43008 (dec_false fact354) (dec_false fact356) (dec_false fact358) (dec_false fact360) (dec_false fact362) (dec_false fact364) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact372) (dec_false fact373) (dec_true fact375) (dec_false fact376) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact385) (dec_false fact387) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43008 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact391, realises90⟩
-- 10000000000101010000000: sum(plane, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact393, fact395, fact397, fact399, fact401, fact403, fact405, fact406, fact407, fact408, fact409, fact411, fact412, fact414, fact415, fact418, fact419, fact420, fact421, fact422, fact424, fact426, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (43009 : Nat).testBit i.val) :=
  Core.mk_realises 43009 (dec_true fact393) (dec_false fact395) (dec_false fact397) (dec_false fact399) (dec_false fact401) (dec_false fact403) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact411) (dec_false fact412) (dec_true fact414) (dec_false fact415) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact424) (dec_false fact426) (dec_false fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43009 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact430, realises91⟩
-- 00001000000101010000000: sum(plane, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact432, fact434, fact436, fact438, fact440, fact442, fact444, fact445, fact446, fact447, fact448, fact450, fact451, fact453, fact454, fact457, fact458, fact459, fact460, fact461, fact463, fact465, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43024 : Nat).testBit i.val) :=
  Core.mk_realises 43024 (dec_false fact432) (dec_false fact434) (dec_false fact436) (dec_false fact438) (dec_true fact440) (dec_false fact442) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact450) (dec_false fact451) (dec_true fact453) (dec_false fact454) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact463) (dec_false fact465) (dec_false fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43024 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact469, realises92⟩
-- 10001000000101010000000: sum(plane, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact471, fact473, fact475, fact477, fact479, fact481, fact483, fact485, fact487, fact489, fact491, fact493, fact494, fact496, fact497, fact499, fact500, fact502, fact504, fact505, fact507, fact509, fact511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (43025 : Nat).testBit i.val) :=
  Core.mk_realises 43025 (dec_true fact471) (dec_false fact473) (dec_false fact475) (dec_false fact477) (dec_true fact479) (dec_false fact481) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact491) (dec_true fact493) (dec_false fact494) (dec_true fact496) (dec_false fact497) (dec_true fact499) (dec_false fact500) (dec_false fact502) (dec_false fact504) (dec_false fact505) (dec_false fact507) (dec_false fact509) (dec_false fact511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43025 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact513, realises93⟩
-- 11001000000101010000000: sum(plane, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (43027 : Nat).testBit i.val) :=
  Core.mk_realises 43027 (dec_true fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_true fact525) (dec_false fact526) (dec_true fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43027 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact537, realises94⟩
-- 10001000000111010000000: open-extension(sum(plane, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (47121 : Nat).testBit i.val) :=
  Core.mk_realises 47121 (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_true fact550) (dec_true fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact561, realises101⟩
-- 10000000000010000001000: sum(opc-rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact563, fact565, fact567, fact568, fact570, fact572, fact574, fact575, fact576, fact577, fact578, fact579, fact581, fact582, fact583, fact585, fact586, fact587, fact588, fact590, fact591, fact592, fact593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (528385 : Nat).testBit i.val) :=
  Core.mk_realises 528385 (dec_true fact563) (dec_false fact565) (dec_false fact567) (dec_false fact568) (dec_false fact570) (dec_false fact572) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_true fact581) (dec_false fact582) (dec_false fact583) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528385 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact595, realises145⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact597, fact599, fact601, fact602, fact604, fact606, fact608, fact609, fact610, fact611, fact612, fact613, fact615, fact616, fact617, fact619, fact620, fact621, fact622, fact624, fact625, fact626, fact627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact597) (dec_false fact599) (dec_false fact601) (dec_false fact602) (dec_true fact604) (dec_false fact606) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_true fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact629, realises147⟩
-- 11001000000010000001000: sum(opc-rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact631, fact633, fact635, fact636, fact638, fact640, fact642, fact643, fact644, fact645, fact646, fact647, fact649, fact650, fact651, fact653, fact654, fact655, fact656, fact658, fact659, fact660, fact661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (528403 : Nat).testBit i.val) :=
  Core.mk_realises 528403 (dec_true fact631) (dec_true fact633) (dec_false fact635) (dec_false fact636) (dec_true fact638) (dec_false fact640) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_true fact649) (dec_false fact650) (dec_false fact651) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528403 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact663, realises148⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact664, fact665, fact666, fact667, fact669, fact672, fact673, fact674, fact676, fact678, fact680, fact682, fact684, fact686, fact688, fact690, fact692, fact693, fact694, fact696, fact698, fact700, fact702⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact669) (dec_true fact672) (dec_true fact673) (dec_false fact674) (dec_false fact676) (dec_false fact678) (dec_false fact680) (dec_false fact682) (dec_true fact684) (dec_false fact686) (dec_false fact688) (dec_false fact690) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact696) (dec_false fact698) (dec_false fact700) (dec_false fact702)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact704, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact705, fact706, fact707, fact708, fact668, fact671, fact670, fact709, fact675, fact677, fact679, fact681, fact683, fact685, fact687, fact689, fact691, fact710, fact711, fact695, fact697, fact699, fact701⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_true fact668) (dec_true fact671) (dec_true fact670) (dec_false fact709) (dec_false fact675) (dec_false fact677) (dec_false fact679) (dec_false fact681) (dec_true fact683) (dec_false fact685) (dec_false fact687) (dec_false fact689) (dec_false fact691) (dec_false fact710) (dec_false fact711) (dec_true fact695) (dec_false fact697) (dec_false fact699) (dec_false fact701)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact703, realises152⟩
-- 11001110000010000001000: sum(opc-rationals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (528499 : Nat).testBit i.val) :=
  Core.mk_realises 528499 (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_true fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528499 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact735, realises153⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_false fact739) (dec_true fact740) (dec_true fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_true fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact759, realises178⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact783, realises183⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact807, realises189⟩
-- 10000000000101010000100: sum(plane, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness280 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact809, fact811, fact813, fact815, fact817, fact819, fact821, fact822, fact823, fact824, fact825, fact827, fact828, fact830, fact831, fact834, fact835, fact836, fact837, fact838, fact843, fact845, fact847⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises280 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  Core.mk_realises 1091585 (dec_true fact809) (dec_false fact811) (dec_false fact813) (dec_false fact815) (dec_false fact817) (dec_false fact819) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_true fact827) (dec_false fact828) (dec_true fact830) (dec_false fact831) (dec_true fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact843) (dec_false fact845) (dec_false fact847)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow280 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact849, realises280⟩
-- 00000000011111110000100: sum(power-nat-scott, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness311 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact859, fact861, fact863, fact864, fact866, fact867, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises311 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113600 : Nat).testBit i.val) :=
  Core.mk_realises 1113600 (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact859) (dec_true fact861) (dec_true fact863) (dec_true fact864) (dec_true fact866) (dec_true fact867) (dec_true fact869) (dec_true fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow311 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact878, realises311⟩
-- 10001000000101000000110: sum(plane, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness342 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact879, fact880, fact881, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact892, fact893, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact903, fact911, fact913⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises342 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3155985 : Nat).testBit i.val) :=
  Core.mk_realises 3155985 (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact892) (dec_false fact893) (dec_true fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_true fact903) (dec_true fact911) (dec_false fact913)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow342 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155985 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact914, realises342⟩
-- 11001000000101000000110: sum(plane, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness343 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact916, fact918, fact920, fact922, fact924, fact926, fact928, fact929, fact930, fact931, fact932, fact934, fact935, fact937, fact938, fact940, fact941, fact942, fact943, fact944, fact946, fact948, fact950⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises343 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  Core.mk_realises 3155987 (dec_true fact916) (dec_true fact918) (dec_false fact920) (dec_false fact922) (dec_true fact924) (dec_false fact926) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact934) (dec_false fact935) (dec_true fact937) (dec_false fact938) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact946) (dec_true fact948) (dec_false fact950)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow343 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact952, realises343⟩
-- 00000000000101010000110: sum(plane, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness387 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises387 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3188736 : Nat).testBit i.val) :=
  Core.mk_realises 3188736 (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964) (dec_false fact965) (dec_true fact966) (dec_false fact967) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_true fact974) (dec_false fact975)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow387 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188736 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact976, realises387⟩
-- 10000000000101010000110: sum(plane, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness388 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises388 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3188737 : Nat).testBit i.val) :=
  Core.mk_realises 3188737 (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988) (dec_false fact989) (dec_true fact990) (dec_false fact991) (dec_true fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_true fact998) (dec_false fact999)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow388 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188737 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1000, realises388⟩
-- 00001000000101010000110: sum(plane, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness389 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1002, fact1004, fact1006, fact1008, fact1010, fact1012, fact1014, fact1015, fact1016, fact1017, fact1018, fact1020, fact1021, fact1023, fact1024, fact1027, fact1028, fact1029, fact1030, fact1031, fact1033, fact1035, fact1037⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises389 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3188752 : Nat).testBit i.val) :=
  Core.mk_realises 3188752 (dec_false fact1002) (dec_false fact1004) (dec_false fact1006) (dec_false fact1008) (dec_true fact1010) (dec_false fact1012) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1020) (dec_false fact1021) (dec_true fact1023) (dec_false fact1024) (dec_true fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1033) (dec_true fact1035) (dec_false fact1037)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow389 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188752 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1039, realises389⟩
-- 10001000000101010000110: sum(plane, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness390 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact1041, fact1043, fact1045, fact1047, fact1049, fact1051, fact1053, fact1055, fact1057, fact1059, fact1061, fact1063, fact1064, fact1066, fact1067, fact1069, fact1070, fact1072, fact1074, fact1075, fact1077, fact1079, fact1081⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises390 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3188753 : Nat).testBit i.val) :=
  Core.mk_realises 3188753 (dec_true fact1041) (dec_false fact1043) (dec_false fact1045) (dec_false fact1047) (dec_true fact1049) (dec_false fact1051) (dec_false fact1053) (dec_false fact1055) (dec_false fact1057) (dec_false fact1059) (dec_false fact1061) (dec_true fact1063) (dec_false fact1064) (dec_true fact1066) (dec_false fact1067) (dec_true fact1069) (dec_false fact1070) (dec_false fact1072) (dec_false fact1074) (dec_false fact1075) (dec_true fact1077) (dec_true fact1079) (dec_false fact1081)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow390 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188753 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact1083, realises390⟩
-- 11001000000101010000110: sum(plane, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness391 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises391 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3188755 : Nat).testBit i.val) :=
  Core.mk_realises 3188755 (dec_true fact1084) (dec_true fact1085) (dec_false fact1086) (dec_false fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_true fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_true fact1105) (dec_false fact1106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow391 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188755 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1107, realises391⟩
-- 00000000000111010000110: open-extension(sum(plane, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness395 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises395 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3192832 : Nat).testBit i.val) :=
  Core.mk_realises 3192832 (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119) (dec_true fact1120) (dec_true fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_true fact1129) (dec_false fact1130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow395 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192832 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1131, realises395⟩
-- 10001000000111010000110: open-extension(sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness398 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises398 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3192849 : Nat).testBit i.val) :=
  Core.mk_realises 3192849 (dec_true fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143) (dec_true fact1144) (dec_true fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_true fact1153) (dec_false fact1154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow398 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192849 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1155, realises398⟩
-- 00000000111111100001110: sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness452 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1165, fact1169, fact1171, fact1172, fact1174, fact1176, fact1178, fact1180, fact1182, fact1184, fact1185, fact1186, fact1188, fact1190, fact1192, fact1193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises452 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702528 : Nat).testBit i.val) :=
  Core.mk_realises 3702528 (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1165) (dec_true fact1169) (dec_true fact1171) (dec_true fact1172) (dec_true fact1174) (dec_true fact1176) (dec_true fact1178) (dec_true fact1180) (dec_false fact1182) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1188) (dec_true fact1190) (dec_true fact1192) (dec_false fact1193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow452 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1195, realises452⟩
-- 10000001111111100001110: sum(poset-two-zeros, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness453 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises453 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702657 : Nat).testBit i.val) :=
  Core.mk_realises 3702657 (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_true fact1204) (dec_true fact1205) (dec_true fact1206) (dec_true fact1207) (dec_true fact1208) (dec_true fact1209) (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_true fact1216) (dec_true fact1217) (dec_false fact1218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow453 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1219, realises453⟩
-- 10001000000101000000001: closed-extension(sum(plane, product(cofinite-reals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness529 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1221, fact1222, fact1223, fact1224, fact1226, fact1228, fact1230, fact1232, fact1234, fact1236, fact1238, fact1241, fact1243, fact1246, fact1248, fact1250, fact1252, fact1253, fact1255, fact1257, fact1260, fact1263, fact1264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises529 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  Core.mk_realises 4204561 (dec_true fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1226) (dec_false fact1228) (dec_false fact1230) (dec_false fact1232) (dec_false fact1234) (dec_false fact1236) (dec_false fact1238) (dec_true fact1241) (dec_false fact1243) (dec_true fact1246) (dec_false fact1248) (dec_false fact1250) (dec_false fact1252) (dec_false fact1253) (dec_false fact1255) (dec_false fact1257) (dec_false fact1260) (dec_false fact1263) (dec_true fact1264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow529 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1266, realises529⟩
-- 11001000000101000000001: sum(plane, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness530 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1220, fact1267, fact1268, fact1270, fact1225, fact1227, fact1229, fact1231, fact1233, fact1235, fact1237, fact1240, fact1242, fact1245, fact1247, fact1249, fact1251, fact1271, fact1254, fact1256, fact1259, fact1262, fact1274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises530 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  Core.mk_realises 4204563 (dec_true fact1220) (dec_true fact1267) (dec_false fact1268) (dec_false fact1270) (dec_true fact1225) (dec_false fact1227) (dec_false fact1229) (dec_false fact1231) (dec_false fact1233) (dec_false fact1235) (dec_false fact1237) (dec_true fact1240) (dec_false fact1242) (dec_true fact1245) (dec_false fact1247) (dec_false fact1249) (dec_false fact1251) (dec_false fact1271) (dec_false fact1254) (dec_false fact1256) (dec_false fact1259) (dec_false fact1262) (dec_true fact1274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow530 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1265, realises530⟩
-- 00001000000000010000001: closed-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness580 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises580 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  Core.mk_realises 4227088 (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow580 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1298, realises580⟩
-- 11101110000000010000001: sum(plane, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness590 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1309, fact1310, fact1312, fact1319, fact1321, fact1325, fact1327, fact1330, fact1332, fact1338, fact1339, fact1343, fact1344, fact1345, fact1347, fact1349, fact1353, fact1356, fact1357, fact1358, fact1359, fact1360, fact1363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises590 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  Core.mk_realises 4227191 (dec_true fact1309) (dec_true fact1310) (dec_true fact1312) (dec_false fact1319) (dec_true fact1321) (dec_true fact1325) (dec_true fact1327) (dec_false fact1330) (dec_false fact1332) (dec_false fact1338) (dec_false fact1339) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1347) (dec_true fact1349) (dec_false fact1353) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow590 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1365, realises590⟩
-- 00001000000010010000001: closed-extension(open-extension(sum(plane, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness597 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1366, fact1367, fact1369, fact1373, fact1374, fact1368, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1392, fact1393, fact1394, fact1390, fact1395, fact1396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises597 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  Core.mk_realises 4231184 (dec_false fact1366) (dec_false fact1367) (dec_false fact1369) (dec_false fact1373) (dec_true fact1374) (dec_false fact1368) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_false fact1385) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1390) (dec_false fact1395) (dec_true fact1396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow597 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1397, realises597⟩
-- 11101110000010010000001: sum(torus, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness605 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1399, fact1401, fact1404, fact1405, fact1407, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1419, fact1420, fact1421, fact1423, fact1424, fact1425, fact1426, fact1428, fact1429, fact1430, fact1432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises605 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  Core.mk_realises 4231287 (dec_true fact1399) (dec_true fact1401) (dec_true fact1404) (dec_false fact1405) (dec_true fact1407) (dec_true fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow605 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1434, realises605⟩
-- 00000000000101010000001: sum(plane, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness609 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1436, fact1438, fact1440, fact1442, fact1444, fact1446, fact1448, fact1449, fact1450, fact1451, fact1452, fact1454, fact1455, fact1457, fact1458, fact1461, fact1462, fact1463, fact1464, fact1465, fact1467, fact1469, fact1471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises609 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237312 : Nat).testBit i.val) :=
  Core.mk_realises 4237312 (dec_false fact1436) (dec_false fact1438) (dec_false fact1440) (dec_false fact1442) (dec_false fact1444) (dec_false fact1446) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_true fact1454) (dec_false fact1455) (dec_true fact1457) (dec_false fact1458) (dec_true fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1467) (dec_false fact1469) (dec_true fact1471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow609 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237312 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1473, realises609⟩
-- 10000000000101010000001: closed-extension(sum(plane, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness610 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises610 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  Core.mk_realises 4237313 (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_true fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow610 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1497, realises610⟩
-- 00001000000101010000001: sum(plane, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness611 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1499, fact1501, fact1503, fact1505, fact1507, fact1509, fact1511, fact1512, fact1513, fact1514, fact1515, fact1517, fact1518, fact1520, fact1521, fact1524, fact1525, fact1526, fact1527, fact1528, fact1530, fact1532, fact1534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises611 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  Core.mk_realises 4237328 (dec_false fact1499) (dec_false fact1501) (dec_false fact1503) (dec_false fact1505) (dec_true fact1507) (dec_false fact1509) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1517) (dec_false fact1518) (dec_true fact1520) (dec_false fact1521) (dec_true fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1530) (dec_false fact1532) (dec_true fact1534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow611 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1536, realises611⟩
-- 10001000000101010000001: sum(plane, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness612 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact1538, fact1540, fact1542, fact1544, fact1546, fact1548, fact1550, fact1552, fact1554, fact1556, fact1558, fact1560, fact1561, fact1563, fact1564, fact1566, fact1567, fact1569, fact1571, fact1573, fact1575, fact1577, fact1579⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises612 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  Core.mk_realises 4237329 (dec_true fact1538) (dec_false fact1540) (dec_false fact1542) (dec_false fact1544) (dec_true fact1546) (dec_false fact1548) (dec_false fact1550) (dec_false fact1552) (dec_false fact1554) (dec_false fact1556) (dec_false fact1558) (dec_true fact1560) (dec_false fact1561) (dec_true fact1563) (dec_false fact1564) (dec_true fact1566) (dec_false fact1567) (dec_false fact1569) (dec_false fact1571) (dec_false fact1573) (dec_false fact1575) (dec_false fact1577) (dec_true fact1579)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow612 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact1581, realises612⟩
-- 11001000000101010000001: sum(plane, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness613 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) := ⟨fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises613 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  Core.mk_realises 4237331 (dec_true fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact1593) (dec_false fact1594) (dec_true fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow613 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact1605, realises613⟩
-- 00001110000101010000001: sum(plane, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness614 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises614 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4237424 : Nat).testBit i.val) :=
  Core.mk_realises 4237424 (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_false fact1618) (dec_true fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow614 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237424 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1629, realises614⟩
-- 10001000000111010000001: open-extension(sum(plane, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness625 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises625 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  Core.mk_realises 4241425 (dec_true fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_false fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow625 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))), inferInstance, fact1653, realises625⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_true fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_true fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1677, realises687⟩
-- 11101110000000010001001: sum(metric-fan, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness712 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises712 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  Core.mk_realises 4751479 (dec_true fact1678) (dec_true fact1679) (dec_true fact1680) (dec_false fact1681) (dec_true fact1682) (dec_true fact1683) (dec_true fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow712 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1701, realises712⟩
-- 11101110000010010001001: opc-sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness725 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (T1Space (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(T2Space (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (CompactSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(Finite (OnePoint TopologyByExample.SequentialFan))) ∧ (Countable (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (BaireSpace (OnePoint TopologyByExample.SequentialFan)) := ⟨fact1308, fact1307, fact1311, fact1318, fact1320, fact1324, fact1326, fact1329, fact1331, fact1337, fact1336, fact1342, fact1418, fact1341, fact1346, fact1348, fact1352, fact1355, fact1351, fact1333, fact1328, fact1335, fact1362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises725 : Core.studyRow (OnePoint TopologyByExample.SequentialFan) = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  Core.mk_realises 4755575 (dec_true fact1308) (dec_true fact1307) (dec_true fact1311) (dec_false fact1318) (dec_true fact1320) (dec_true fact1324) (dec_true fact1326) (dec_false fact1329) (dec_false fact1331) (dec_false fact1337) (dec_false fact1336) (dec_false fact1342) (dec_true fact1418) (dec_false fact1341) (dec_false fact1346) (dec_true fact1348) (dec_false fact1352) (dec_false fact1355) (dec_false fact1351) (dec_true fact1333) (dec_false fact1328) (dec_false fact1335) (dec_true fact1362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow725 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.SequentialFan), inferInstance, fact1364, realises725⟩
-- 10000000000101000000101: sum(plane, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness757 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1703, fact1705, fact1707, fact1709, fact1711, fact1713, fact1715, fact1716, fact1717, fact1718, fact1719, fact1721, fact1722, fact1724, fact1725, fact1727, fact1728, fact1729, fact1730, fact1731, fact1733, fact1735, fact1737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises757 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  Core.mk_realises 5253121 (dec_true fact1703) (dec_false fact1705) (dec_false fact1707) (dec_false fact1709) (dec_false fact1711) (dec_false fact1713) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_true fact1721) (dec_false fact1722) (dec_true fact1724) (dec_false fact1725) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_true fact1733) (dec_false fact1735) (dec_true fact1737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow757 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1739, realises757⟩
-- 10000000000101010000101: sum(plane, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness826 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises826 : Core.studyRow ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  Core.mk_realises 5285889 (dec_true fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_true fact1751) (dec_false fact1752) (dec_true fact1753) (dec_false fact1754) (dec_true fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_true fact1760) (dec_false fact1761) (dec_true fact1762)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow826 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1763, realises826⟩
-- 10001111111101110000101: particular-point-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness862 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := ⟨fact1767, fact1772, fact1778, fact1776, fact1779, fact1783, fact1782, fact1766, fact1784, fact1780, fact1781, fact1786, fact1789, fact1785, fact1790, fact1791, fact1792, fact1797, fact1774, fact1770, fact1773, fact1798, fact1799⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises862 : Core.studyRow (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  Core.mk_realises 5304305 (dec_true fact1767) (dec_false fact1772) (dec_false fact1778) (dec_false fact1776) (dec_true fact1779) (dec_true fact1783) (dec_true fact1782) (dec_true fact1766) (dec_true fact1784) (dec_true fact1780) (dec_true fact1781) (dec_true fact1786) (dec_false fact1789) (dec_true fact1785) (dec_true fact1790) (dec_true fact1791) (dec_false fact1792) (dec_false fact1797) (dec_false fact1774) (dec_false fact1770) (dec_true fact1773) (dec_false fact1798) (dec_true fact1799)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow862 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact1765, realises862⟩
-- 10001000000101000000111: closed-extension(sum(plane, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness906 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises906 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  Core.mk_realises 7350289 (dec_true fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_true fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_true fact1811) (dec_false fact1812) (dec_true fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_true fact1820) (dec_true fact1821) (dec_true fact1822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow906 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1823, realises906⟩
-- 00000000000101010000111: closed-extension(sum(plane, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness966 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises966 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7383040 : Nat).testBit i.val) :=
  Core.mk_realises 7383040 (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_true fact1835) (dec_false fact1836) (dec_true fact1837) (dec_false fact1838) (dec_true fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_true fact1844) (dec_true fact1845) (dec_true fact1846)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow966 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1847, realises966⟩
-- 10000000000101010000111: sum(plane, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness967 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises967 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7383041 : Nat).testBit i.val) :=
  Core.mk_realises 7383041 (dec_true fact1848) (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_false fact1853) (dec_false fact1854) (dec_false fact1855) (dec_false fact1856) (dec_false fact1857) (dec_false fact1858) (dec_true fact1859) (dec_false fact1860) (dec_true fact1861) (dec_false fact1862) (dec_true fact1863) (dec_false fact1864) (dec_false fact1865) (dec_false fact1866) (dec_false fact1867) (dec_true fact1868) (dec_true fact1869) (dec_true fact1870)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow967 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383041 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1871, realises967⟩
-- 00001000000101010000111: closed-extension(sum(plane, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness968 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892, fact1893, fact1894⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises968 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7383056 : Nat).testBit i.val) :=
  Core.mk_realises 7383056 (dec_false fact1872) (dec_false fact1873) (dec_false fact1874) (dec_false fact1875) (dec_true fact1876) (dec_false fact1877) (dec_false fact1878) (dec_false fact1879) (dec_false fact1880) (dec_false fact1881) (dec_false fact1882) (dec_true fact1883) (dec_false fact1884) (dec_true fact1885) (dec_false fact1886) (dec_true fact1887) (dec_false fact1888) (dec_false fact1889) (dec_false fact1890) (dec_false fact1891) (dec_true fact1892) (dec_true fact1893) (dec_true fact1894)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow968 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383056 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1895, realises968⟩
-- 10001000000101010000111: closed-extension(sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness969 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909, fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises969 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7383057 : Nat).testBit i.val) :=
  Core.mk_realises 7383057 (dec_true fact1896) (dec_false fact1897) (dec_false fact1898) (dec_false fact1899) (dec_true fact1900) (dec_false fact1901) (dec_false fact1902) (dec_false fact1903) (dec_false fact1904) (dec_false fact1905) (dec_false fact1906) (dec_true fact1907) (dec_false fact1908) (dec_true fact1909) (dec_false fact1910) (dec_true fact1911) (dec_false fact1912) (dec_false fact1913) (dec_false fact1914) (dec_false fact1915) (dec_true fact1916) (dec_true fact1917) (dec_true fact1918)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow969 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1919, realises969⟩
-- 00001110000101010000111: sum(plane, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness970 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931, fact1932, fact1933, fact1934, fact1935, fact1936, fact1937, fact1938, fact1939, fact1940, fact1941, fact1942⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises970 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7383152 : Nat).testBit i.val) :=
  Core.mk_realises 7383152 (dec_false fact1920) (dec_false fact1921) (dec_false fact1922) (dec_false fact1923) (dec_true fact1924) (dec_true fact1925) (dec_true fact1926) (dec_false fact1927) (dec_false fact1928) (dec_false fact1929) (dec_false fact1930) (dec_true fact1931) (dec_false fact1932) (dec_true fact1933) (dec_false fact1934) (dec_true fact1935) (dec_false fact1936) (dec_false fact1937) (dec_false fact1938) (dec_false fact1939) (dec_true fact1940) (dec_true fact1941) (dec_true fact1942)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow970 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383152 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1943, realises970⟩
-- 10001110000101010000111: closed-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness971 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) := ⟨fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955, fact1956, fact1957, fact1958, fact1959, fact1960, fact1961, fact1962, fact1963, fact1964, fact1965, fact1966⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises971 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ × ℝ)) = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  Core.mk_realises 7383153 (dec_true fact1944) (dec_false fact1945) (dec_false fact1946) (dec_false fact1947) (dec_true fact1948) (dec_true fact1949) (dec_true fact1950) (dec_false fact1951) (dec_false fact1952) (dec_false fact1953) (dec_false fact1954) (dec_true fact1955) (dec_false fact1956) (dec_true fact1957) (dec_false fact1958) (dec_true fact1959) (dec_false fact1960) (dec_false fact1961) (dec_false fact1962) (dec_false fact1963) (dec_true fact1964) (dec_true fact1965) (dec_true fact1966)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow971 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ × ℝ)), inferInstance, fact1967, realises971⟩
-- 11111110000101010000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness972 : (TopologyByExample.TDSpace (ℝ × ℝ)) ∧ (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (TopologyByExample.DSpace (ℝ × ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℝ × ℝ)) ∧ (TopologyByExample.SoberSpace (ℝ × ℝ)) ∧ (¬(AlexandrovDiscrete (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.BSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.CSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoreCompactSpace (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (¬(PrespectralSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(Finite (ℝ × ℝ))) ∧ (¬(Countable (ℝ × ℝ))) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (SecondCountableTopology (ℝ × ℝ)) ∧ (BaireSpace (ℝ × ℝ)) := ⟨fact171, fact253, fact241, fact240, fact180, fact259, fact258, fact187, fact189, fact191, fact193, fact196, fact199, fact201, fact204, fact242, fact208, fact210, fact212, fact214, fact841, fact909, fact1272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises972 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  Core.mk_realises 7383167 (dec_true fact171) (dec_true fact253) (dec_true fact241) (dec_true fact240) (dec_true fact180) (dec_true fact259) (dec_true fact258) (dec_false fact187) (dec_false fact189) (dec_false fact191) (dec_false fact193) (dec_true fact196) (dec_false fact199) (dec_true fact201) (dec_false fact204) (dec_true fact242) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_true fact841) (dec_true fact909) (dec_true fact1272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow972 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, fact222, realises972⟩
-- 00000000000111010000111: closed-extension(open-extension(sum(plane, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness978 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1968, fact1970, fact1972, fact1976, fact1969, fact1971, fact1977, fact1978, fact1979, fact1980, fact1981, fact1982, fact1983, fact1984, fact1985, fact1986, fact1987, fact1988, fact1989, fact1990, fact1991, fact1992, fact1993⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises978 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7387136 : Nat).testBit i.val) :=
  Core.mk_realises 7387136 (dec_false fact1968) (dec_false fact1970) (dec_false fact1972) (dec_false fact1976) (dec_false fact1969) (dec_false fact1971) (dec_false fact1977) (dec_false fact1978) (dec_false fact1979) (dec_false fact1980) (dec_false fact1981) (dec_true fact1982) (dec_true fact1983) (dec_true fact1984) (dec_false fact1985) (dec_true fact1986) (dec_false fact1987) (dec_false fact1988) (dec_false fact1989) (dec_false fact1990) (dec_true fact1991) (dec_true fact1992) (dec_true fact1993)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow978 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1994, realises978⟩
-- 10001110000111010000111: open-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness983 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) := ⟨fact1995, fact1996, fact1997, fact1998, fact1999, fact2000, fact2001, fact2002, fact2003, fact2004, fact2005, fact2006, fact2007, fact2008, fact2009, fact2010, fact2011, fact2012, fact2013, fact2014, fact2015, fact2016, fact2017⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises983 : Core.studyRow (TopologyByExample.OpenExtension (ℝ × ℝ)) = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  Core.mk_realises 7387249 (dec_true fact1995) (dec_false fact1996) (dec_false fact1997) (dec_false fact1998) (dec_true fact1999) (dec_true fact2000) (dec_true fact2001) (dec_false fact2002) (dec_false fact2003) (dec_false fact2004) (dec_false fact2005) (dec_true fact2006) (dec_true fact2007) (dec_true fact2008) (dec_false fact2009) (dec_true fact2010) (dec_false fact2011) (dec_false fact2012) (dec_false fact2013) (dec_false fact2014) (dec_true fact2015) (dec_true fact2016) (dec_true fact2017)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow983 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ × ℝ)), inferInstance, fact2018, realises983⟩
-- 00001110111111110000111: power-nat-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1011 : (¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(T1Space TopologyByExample.PowerNatScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(T2Space TopologyByExample.PowerNatScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace) ∧ (CompactSpace TopologyByExample.PowerNatScottSpace) ∧ (LocallyCompactSpace TopologyByExample.PowerNatScottSpace) ∧ (PrespectralSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(Finite TopologyByExample.PowerNatScottSpace)) ∧ (¬(Countable TopologyByExample.PowerNatScottSpace)) ∧ (FirstCountableTopology TopologyByExample.PowerNatScottSpace) ∧ (SecondCountableTopology TopologyByExample.PowerNatScottSpace) ∧ (BaireSpace TopologyByExample.PowerNatScottSpace) := ⟨Shared00.fact225, Shared00.fact226, Shared00.fact228, Shared00.fact231, Shared00.fact215, Shared00.fact217, Shared00.fact216, Shared00.fact211, Shared00.fact230, Shared00.fact212, Shared00.fact213, Shared00.fact222, Shared00.fact220, Shared00.fact214, Shared00.fact221, Shared00.fact219, Shared00.fact229, Shared00.fact233, Shared00.fact223, Shared00.fact210, Shared00.fact224, Shared00.fact209, Shared00.fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1011 : Core.studyRow (TopologyByExample.PowerNatScottSpace) = (fun i ↦ (7405424 : Nat).testBit i.val) :=
  Core.mk_realises 7405424 (dec_false Shared00.fact225) (dec_false Shared00.fact226) (dec_false Shared00.fact228) (dec_false Shared00.fact231) (dec_true Shared00.fact215) (dec_true Shared00.fact217) (dec_true Shared00.fact216) (dec_false Shared00.fact211) (dec_true Shared00.fact230) (dec_true Shared00.fact212) (dec_true Shared00.fact213) (dec_true Shared00.fact222) (dec_true Shared00.fact220) (dec_true Shared00.fact214) (dec_true Shared00.fact221) (dec_true Shared00.fact219) (dec_false Shared00.fact229) (dec_false Shared00.fact233) (dec_false Shared00.fact223) (dec_false Shared00.fact210) (dec_true Shared00.fact224) (dec_true Shared00.fact209) (dec_true Shared00.fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1011 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PowerNatScottSpace), inferInstance, Shared00.fact208, realises1011⟩
-- 00001110111111100001111: product(poset-two-zeros, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1055 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1156, fact2019, fact2020, fact2021, fact1167, fact2023, fact2022, fact1164, fact1168, fact1170, fact1166, fact1173, fact1175, fact1177, fact1179, fact1181, fact1183, fact2024, fact2025, fact1187, fact1189, fact1191, fact2026⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1055 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7896944 : Nat).testBit i.val) :=
  Core.mk_realises 7896944 (dec_false fact1156) (dec_false fact2019) (dec_false fact2020) (dec_false fact2021) (dec_true fact1167) (dec_true fact2023) (dec_true fact2022) (dec_false fact1164) (dec_true fact1168) (dec_true fact1170) (dec_true fact1166) (dec_true fact1173) (dec_true fact1175) (dec_true fact1177) (dec_true fact1179) (dec_false fact1181) (dec_false fact1183) (dec_false fact2024) (dec_false fact2025) (dec_true fact1187) (dec_true fact1189) (dec_true fact1191) (dec_true fact2026)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1055 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1194, realises1055⟩
-- 10001111111111100001111: poset-two-zeros
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1057 : (TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros) ∧ (¬(T1Space TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(T2Space TopologyByExample.PosetTwoZeros)) ∧ (TopologyByExample.DSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros) ∧ (AlexandrovDiscrete TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.BSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.CSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros) ∧ (CompactSpace TopologyByExample.PosetTwoZeros) ∧ (LocallyCompactSpace TopologyByExample.PosetTwoZeros) ∧ (PrespectralSpace TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(Finite TopologyByExample.PosetTwoZeros)) ∧ (Countable TopologyByExample.PosetTwoZeros) ∧ (FirstCountableTopology TopologyByExample.PosetTwoZeros) ∧ (SecondCountableTopology TopologyByExample.PosetTwoZeros) ∧ (BaireSpace TopologyByExample.PosetTwoZeros) := ⟨Shared03.fact240, Shared03.fact241, Shared03.fact231, Shared03.fact242, Shared03.fact227, Shared03.fact243, Shared03.fact238, Shared03.fact215, Shared03.fact236, Shared03.fact216, Shared03.fact219, Shared03.fact225, Shared03.fact221, Shared03.fact224, Shared03.fact222, Shared03.fact220, Shared03.fact233, Shared03.fact244, Shared03.fact228, Shared03.fact226, Shared03.fact229, Shared03.fact237, Shared03.fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1057 : Core.studyRow (TopologyByExample.PosetTwoZeros) = (fun i ↦ (7897073 : Nat).testBit i.val) :=
  Core.mk_realises 7897073 (dec_true Shared03.fact240) (dec_false Shared03.fact241) (dec_false Shared03.fact231) (dec_false Shared03.fact242) (dec_true Shared03.fact227) (dec_true Shared03.fact243) (dec_true Shared03.fact238) (dec_true Shared03.fact215) (dec_true Shared03.fact236) (dec_true Shared03.fact216) (dec_true Shared03.fact219) (dec_true Shared03.fact225) (dec_true Shared03.fact221) (dec_true Shared03.fact224) (dec_true Shared03.fact222) (dec_false Shared03.fact220) (dec_false Shared03.fact233) (dec_false Shared03.fact244) (dec_false Shared03.fact228) (dec_true Shared03.fact226) (dec_true Shared03.fact229) (dec_true Shared03.fact237) (dec_true Shared03.fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1057 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897073 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PosetTwoZeros), inferInstance, Shared03.fact239, realises1057⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
