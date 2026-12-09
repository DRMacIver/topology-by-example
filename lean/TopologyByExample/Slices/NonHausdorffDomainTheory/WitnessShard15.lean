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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp1 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp2 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp5 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp6 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp7 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp8 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp9 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp10 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp11 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp14 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp15 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp16 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp19 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp24 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp26 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp27 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp28 := (TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp29 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp30 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp33 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp35 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp36 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp37 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp38 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp39 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp42 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp44 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp46 := (TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp47 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp48 := TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp49 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))
private noncomputable abbrev sp51 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp52 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp53 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp54 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp55 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp56 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp58 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp59 := (ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp60 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp61 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp64 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp65 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp66 := (CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))
private noncomputable abbrev sp67 := (TopologyByExample.TwoLimitSequence) × (ℚ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic66 _ _ _ Shared03.fact445 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact1 : ¬(T1Space (sp34)) :=
  propLogic66 _ _ _ Shared02.fact751 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic66 _ _ _ Shared00.fact688 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact3 : ¬(T2Space (sp34)) :=
  propLogic66 _ _ _ Shared00.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic66 _ _ _ Shared03.fact414 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic66 _ _ _ Shared03.fact440 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic66 _ _ _ Shared03.fact441 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic66 _ _ _ Shared00.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact8 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
private theorem fact9 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic63 _ _ _ Shared02.fact1085 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact10 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic64 _ _ _ Shared00.fact690 fact9 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic66 _ _ _ Shared00.fact677 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact12 : ¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_cSpace
private theorem fact13 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic41 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic65 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact15 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
private theorem fact16 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact17 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact18 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact19 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic63 _ _ _ Shared03.fact797 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact20 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic64 _ _ _ Shared02.fact730 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact21 : ¬(CompactSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact724 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact22 : LocallyCompactSpace (sp58) :=
  propLogic63 _ _ _ Shared03.fact796 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact23 : LocallyCompactSpace (sp34) :=
  propLogic64 _ _ _ Shared02.fact729 fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact24 : ¬(PrespectralSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact726 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact25 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact788 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact26 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic65 _ _ _ fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact27 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic66 _ _ _ Shared00.fact689 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact28 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic66 _ _ _ Shared00.fact695 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact29 : ¬(Finite (sp34)) :=
  propLogic66 _ _ _ Shared00.fact685 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact30 : ¬(Countable (sp34)) :=
  propLogic66 _ _ _ Shared00.fact674 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact31 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
private theorem fact32 : ¬(FirstCountableTopology (sp58)) :=
  propLogic41 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact33 : ¬(FirstCountableTopology (sp34)) :=
  propLogic65 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact34 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact35 : ¬(SecondCountableTopology (sp58)) :=
  propLogic41 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact36 : ¬(SecondCountableTopology (sp34)) :=
  propLogic65 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact37 : ¬(BaireSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact720 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact38 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
private theorem fact39 : T0Space (sp58) :=
  propLogic63 _ _ _ Shared03.fact822 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact40 : T0Space (sp34) :=
  propLogic64 _ _ _ Shared03.fact439 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact41 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic76 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp34)))
private theorem fact42 : ¬(T1Space (sp17)) :=
  have h77 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h77
  have _h76 : Nonempty (sp34) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact43 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have h81 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h81
  have _h80 : Nonempty (sp34) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact44 : ¬(T2Space (sp17)) :=
  have h85 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h85
  have _h84 : Nonempty (sp34) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact45 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic76 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact46 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic76 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact47 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic76 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact48 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic76 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact49 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic71 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact50 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic76 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact51 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic76 _ _ fact14 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact52 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic71 _ _ fact20 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact53 : CompactSpace (sp17) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact54 : LocallyCompactSpace (sp17) :=
  propLogic71 _ _ fact23 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact55 : ¬(PrespectralSpace (sp17)) :=
  propLogic76 _ _ fact24 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact56 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic76 _ _ fact26 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact57 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic76 _ _ fact27 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp17)) :=
  have h115 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h115
  have _h114 : Nonempty (sp34) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact59 : ¬(Finite (sp17)) :=
  propLogic76 _ _ fact29 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact60 : ¬(Countable (sp17)) :=
  propLogic76 _ _ fact30 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact61 : ¬(FirstCountableTopology (sp17)) :=
  propLogic76 _ _ fact33 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact62 : ¬(SecondCountableTopology (sp17)) :=
  propLogic76 _ _ fact36 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact63 : ¬(BaireSpace (sp17)) :=
  propLogic76 _ _ fact37 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact64 : T0Space (sp17) :=
  propLogic71 _ _ fact40 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact65 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_tdSpace
private theorem fact66 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic66 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic57 _ _ _ fact66 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact68 : ¬(T1Space (sp23)) :=
  propLogic55 _ _ _ Shared03.fact320 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact69 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact313 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact70 : ¬(T2Space (sp23)) :=
  propLogic55 _ _ _ Shared03.fact321 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact71 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact310 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact72 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact317 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact73 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact318 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact74 : ¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact75 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic66 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic57 _ _ _ fact75 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact77 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic64 _ _ _ fact8 Shared03.fact815 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic62 _ _ _ Shared03.fact314 fact77 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact79 : ¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact80 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic66 _ _ _ fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic57 _ _ _ fact80 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact82 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic66 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact83 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic57 _ _ _ fact82 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact84 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic64 _ _ _ fact18 Shared03.fact799 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact85 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic62 _ _ _ Shared03.fact308 fact84 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact86 : ¬(CompactSpace (sp46)) :=
  propLogic65 _ _ _ Shared03.fact792 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact87 : ¬(CompactSpace (sp23)) :=
  propLogic57 _ _ _ fact86 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact88 : LocallyCompactSpace (sp46) :=
  propLogic64 _ _ _ fact17 Shared03.fact812 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact89 : LocallyCompactSpace (sp23) :=
  propLogic62 _ _ _ Shared03.fact307 fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact90 : PrespectralSpace (sp46) :=
  propLogic64 _ _ _ fact16 Shared03.fact795 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact91 : PrespectralSpace (sp23) :=
  propLogic62 _ _ _ Shared03.fact306 fact90 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic65 _ _ _ Shared03.fact789 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact93 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic57 _ _ _ fact92 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact94 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic65 _ _ _ Shared03.fact814 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact95 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic57 _ _ _ fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact96 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact323 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact97 : ¬(Finite (sp23)) :=
  propLogic55 _ _ _ Shared03.fact311 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact98 : ¬(Countable (sp46)) :=
  propLogic65 _ _ _ Shared03.fact801 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact99 : ¬(Countable (sp23)) :=
  propLogic57 _ _ _ fact98 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact100 : ¬(FirstCountableTopology (sp46)) :=
  propLogic66 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact101 : ¬(FirstCountableTopology (sp23)) :=
  propLogic57 _ _ _ fact100 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact102 : ¬(SecondCountableTopology (sp46)) :=
  propLogic65 _ _ _ Shared03.fact818 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact103 : ¬(SecondCountableTopology (sp23)) :=
  propLogic57 _ _ _ fact102 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact104 : ¬(BaireSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact301 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact105 : T0Space (sp46) :=
  propLogic64 _ _ _ fact38 Shared03.fact827 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact106 : T0Space (sp23) :=
  propLogic62 _ _ _ Shared03.fact316 fact105 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact107 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic41 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact108 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic65 _ _ _ fact107 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact109 : ¬(T1Space (sp35)) :=
  propLogic66 _ _ _ Shared03.fact832 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact110 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic66 _ _ _ Shared03.fact810 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact111 : ¬(T2Space (sp35)) :=
  propLogic66 _ _ _ Shared03.fact834 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact112 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact310 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact113 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic65 _ _ _ fact112 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact114 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact317 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact115 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic65 _ _ _ fact114 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact116 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact318 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact117 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic65 _ _ _ fact116 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact118 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic41 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact119 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic65 _ _ _ fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact120 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact314 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact121 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic64 _ _ _ Shared02.fact1085 fact120 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact122 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic41 _ _ _ fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact123 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic65 _ _ _ fact122 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact124 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic41 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact125 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic65 _ _ _ fact124 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact126 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact308 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact127 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic64 _ _ _ Shared03.fact797 fact126 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact128 : CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact129 : CompactSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact305 fact128 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact130 : CompactSpace (sp35) :=
  propLogic64 _ _ _ Shared02.fact1011 fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact131 : LocallyCompactSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact307 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact132 : LocallyCompactSpace (sp35) :=
  propLogic64 _ _ _ Shared03.fact796 fact131 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact133 : PrespectralSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact306 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact134 : PrespectralSpace (sp35) :=
  propLogic64 _ _ _ Shared03.fact793 fact133 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact135 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic66 _ _ _ Shared03.fact788 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact136 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic66 _ _ _ Shared01.fact732 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact137 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic66 _ _ _ Shared03.fact839 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact138 : ¬(Finite (sp35)) :=
  propLogic66 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact139 : ¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_countable
private theorem fact140 : ¬(Countable (sp57)) :=
  propLogic41 _ _ _ fact139 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact141 : ¬(Countable (sp35)) :=
  propLogic65 _ _ _ fact140 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact142 : ¬(FirstCountableTopology (sp57)) :=
  propLogic41 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact143 : ¬(FirstCountableTopology (sp35)) :=
  propLogic65 _ _ _ fact142 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact144 : ¬(SecondCountableTopology (sp57)) :=
  propLogic41 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact145 : ¬(SecondCountableTopology (sp35)) :=
  propLogic65 _ _ _ fact144 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact146 : ¬(BaireSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact301 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact147 : ¬(BaireSpace (sp35)) :=
  propLogic65 _ _ _ fact146 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact148 : T0Space (sp57) :=
  propLogic63 _ _ _ Shared03.fact316 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact149 : T0Space (sp35) :=
  propLogic64 _ _ _ Shared03.fact822 fact148 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact150 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact445 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact151 : ¬(T1Space (sp56)) :=
  propLogic44 _ _ _ Shared02.fact751 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact152 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic44 _ _ _ Shared00.fact688 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact153 : ¬(T2Space (sp56)) :=
  propLogic44 _ _ _ Shared00.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact154 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact414 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact155 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact440 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact156 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact441 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact157 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic44 _ _ _ Shared00.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact158 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic63 _ _ _ Shared00.fact690 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact159 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic44 _ _ _ Shared00.fact677 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact160 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic41 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact161 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic63 _ _ _ Shared02.fact730 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact162 : ¬(CompactSpace (sp56)) :=
  propLogic44 _ _ _ Shared02.fact724 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact163 : LocallyCompactSpace (sp56) :=
  propLogic63 _ _ _ Shared02.fact729 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact164 : ¬(PrespectralSpace (sp56)) :=
  propLogic44 _ _ _ Shared02.fact726 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact165 : TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact166 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic63 _ _ _ Shared00.fact680 fact165 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact167 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic44 _ _ _ Shared00.fact689 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact168 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic44 _ _ _ Shared00.fact695 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact169 : ¬(Finite (sp56)) :=
  propLogic44 _ _ _ Shared00.fact685 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact170 : ¬(Countable (sp56)) :=
  propLogic44 _ _ _ Shared00.fact674 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact171 : ¬(FirstCountableTopology (sp56)) :=
  propLogic41 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact172 : ¬(SecondCountableTopology (sp56)) :=
  propLogic41 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact173 : ¬(BaireSpace (sp56)) :=
  propLogic44 _ _ _ Shared02.fact720 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact174 : T0Space (sp56) :=
  propLogic63 _ _ _ Shared03.fact439 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact175 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic76 _ _ fact150 («conditional_rule.open-extension-t-d» (X := (sp56)))
private theorem fact176 : ¬(T1Space (sp40)) :=
  have h349 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h349
  have _h348 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact177 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have h353 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h353
  have _h352 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact178 : ¬(T2Space (sp40)) :=
  have h357 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h357
  have _h356 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact179 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic76 _ _ fact154 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact180 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic76 _ _ fact155 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact181 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic76 _ _ fact156 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact182 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic76 _ _ fact157 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact183 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic71 _ _ fact158 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact184 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic76 _ _ fact159 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact185 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic76 _ _ fact160 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact186 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic71 _ _ fact161 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact187 : CompactSpace (sp40) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact188 : LocallyCompactSpace (sp40) :=
  propLogic71 _ _ fact163 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact189 : ¬(PrespectralSpace (sp40)) :=
  propLogic76 _ _ fact164 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact190 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic71 _ _ fact166 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic76 _ _ fact167 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact192 : ¬(ZeroDimensionalSpace (sp40)) :=
  have h387 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h387
  have _h386 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact193 : ¬(Finite (sp40)) :=
  propLogic76 _ _ fact169 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact194 : ¬(Countable (sp40)) :=
  propLogic76 _ _ fact170 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact195 : ¬(FirstCountableTopology (sp40)) :=
  propLogic76 _ _ fact171 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact196 : ¬(SecondCountableTopology (sp40)) :=
  propLogic76 _ _ fact172 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact197 : ¬(BaireSpace (sp40)) :=
  propLogic76 _ _ fact173 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact198 : T0Space (sp40) :=
  propLogic71 _ _ fact174 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact199 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic65 _ _ _ fact107 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact200 : ¬(T1Space (sp57)) :=
  propLogic44 _ _ _ Shared03.fact320 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact201 : ¬(T1Space (sp47)) :=
  propLogic65 _ _ _ fact200 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact202 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact313 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact203 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic65 _ _ _ fact202 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact204 : ¬(T2Space (sp57)) :=
  propLogic44 _ _ _ Shared03.fact321 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact205 : ¬(T2Space (sp47)) :=
  propLogic65 _ _ _ fact204 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact206 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic65 _ _ _ fact112 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact207 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic65 _ _ _ fact114 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact208 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic65 _ _ _ fact116 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact209 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic65 _ _ _ fact118 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact210 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic64 _ _ _ Shared02.fact121 fact120 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact211 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic65 _ _ _ fact122 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact212 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic65 _ _ _ fact124 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact213 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact798 fact126 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact214 : ¬(CompactSpace (sp47)) :=
  propLogic66 _ _ _ Shared03.fact791 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact215 : LocallyCompactSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact780 fact131 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact216 : PrespectralSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact794 fact133 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact217 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact304 fact165 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact218 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic64 _ _ _ Shared02.fact107 fact217 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic66 _ _ _ Shared03.fact813 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact323 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic65 _ _ _ fact220 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact222 : ¬(Finite (sp47)) :=
  propLogic66 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact223 : ¬(Countable (sp47)) :=
  propLogic66 _ _ _ Shared03.fact800 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact224 : ¬(FirstCountableTopology (sp47)) :=
  propLogic65 _ _ _ fact142 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact225 : ¬(SecondCountableTopology (sp47)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact226 : ¬(BaireSpace (sp47)) :=
  propLogic65 _ _ _ fact146 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact227 : T0Space (sp47) :=
  propLogic64 _ _ _ Shared03.fact824 fact148 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact228 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic65 _ _ _ fact107 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact229 : ¬(T1Space (sp20)) :=
  propLogic66 _ _ _ Shared02.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact230 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic66 _ _ _ Shared02.fact169 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact231 : ¬(T2Space (sp20)) :=
  propLogic66 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact232 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic65 _ _ _ fact112 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact233 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic65 _ _ _ fact114 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact234 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic65 _ _ _ fact116 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact235 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic65 _ _ _ fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact236 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic64 _ _ _ Shared02.fact174 fact120 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact237 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic65 _ _ _ fact122 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact238 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic65 _ _ _ fact124 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact239 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic64 _ _ _ Shared02.fact155 fact126 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact240 : CompactSpace (sp20) :=
  propLogic64 _ _ _ Shared02.fact146 fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact241 : LocallyCompactSpace (sp20) :=
  propLogic64 _ _ _ Shared02.fact170 fact131 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact242 : PrespectralSpace (sp20) :=
  propLogic64 _ _ _ Shared02.fact150 fact133 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact243 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic64 _ _ _ Shared02.fact143 fact217 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact244 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic66 _ _ _ Shared02.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic66 _ _ _ Shared02.fact202 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact246 : ¬(Finite (sp20)) :=
  propLogic66 _ _ _ Shared02.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact247 : ¬(Countable (sp20)) :=
  propLogic66 _ _ _ Shared02.fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact248 : ¬(FirstCountableTopology (sp20)) :=
  propLogic65 _ _ _ fact142 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact249 : ¬(SecondCountableTopology (sp20)) :=
  propLogic66 _ _ _ Shared02.fact176 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact250 : ¬(BaireSpace (sp20)) :=
  propLogic65 _ _ _ fact146 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact251 : T0Space (sp20) :=
  propLogic64 _ _ _ Shared02.fact188 fact148 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact252 : TopologicalSpace.NoetherianSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact303 fact15 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact253 : ¬(Finite (sp57)) :=
  propLogic44 _ _ _ Shared03.fact311 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact254 : TopologyByExample.TDSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact966 Shared03.fact934 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp63)))
private theorem fact255 : ¬(T1Space (sp59)) :=
  propLogic65 _ _ _ Shared03.fact937 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp63)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic65 _ _ _ Shared03.fact925 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact257 : ¬(T2Space (sp59)) :=
  propLogic65 _ _ _ Shared03.fact938 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp63)))
private theorem fact258 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic65 _ _ _ Shared03.fact924 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact259 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic65 _ _ _ Shared03.fact939 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp63)))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic65 _ _ _ Shared03.fact933 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp63)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h527 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h528 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact930 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact262 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic65 _ _ _ fact261 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp63)))
private theorem fact263 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic65 _ _ _ Shared03.fact932 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp63)))
private theorem fact264 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h535 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h536 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact806 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact265 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic65 _ _ _ fact264 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact266 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h541 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h542 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact805 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact267 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic65 _ _ _ fact266 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact268 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic66 _ _ _ Shared03.fact955 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp63)))
private theorem fact269 : ¬(CompactSpace (sp59)) :=
  propLogic66 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp63)))
private theorem fact270 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic66 _ _ _ Shared03.fact731 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp63)))
private theorem fact271 : ¬(PrespectralSpace (sp59)) :=
  propLogic66 _ _ _ Shared03.fact952 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp63)))
private theorem fact272 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic65 _ _ _ Shared03.fact917 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp63)))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h557 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h558 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ Shared00.fact997 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact274 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic65 _ _ _ fact273 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp63)))
private theorem fact275 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic65 _ _ _ Shared03.fact940 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp63)))
private theorem fact276 : ¬(Finite (sp63)) :=
  have _h565 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h566 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact311 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact277 : ¬(Finite (sp59)) :=
  propLogic65 _ _ _ fact276 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp63)))
private theorem fact278 : Countable (sp59) :=
  propLogic64 _ _ _ Shared03.fact726 Shared03.fact923 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp63)))
private theorem fact279 : FirstCountableTopology (sp63) :=
  propLogic25 _ _ _ Shared02.fact827 Shared03.fact312 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact280 : FirstCountableTopology (sp59) :=
  propLogic64 _ _ _ Shared03.fact960 fact279 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp63)))
private theorem fact281 : SecondCountableTopology (sp63) :=
  propLogic25 _ _ _ Shared03.fact920 Shared03.fact315 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact282 : SecondCountableTopology (sp59) :=
  propLogic64 _ _ _ Shared03.fact969 fact281 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp63)))
private theorem fact283 : ¬(BaireSpace (sp59)) :=
  propLogic65 _ _ _ Shared03.fact915 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp63)))
private theorem fact284 : T0Space (sp59) :=
  propLogic64 _ _ _ Shared03.fact760 Shared03.fact936 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp63)))
private theorem fact285 : TopologyByExample.TDSpace (sp66) :=
  propLogic62 _ _ _ Shared03.fact361 Shared01.fact856 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact286 : T1Space (sp66) :=
  propLogic62 _ _ _ Shared03.fact329 Shared01.fact859 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact287 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic55 _ _ _ Shared02.fact510 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact288 : ¬(T2Space (sp66)) :=
  propLogic55 _ _ _ Shared02.fact523 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact289 : TopologyByExample.DSpace (sp66) :=
  propLogic62 _ _ _ Shared03.fact330 Shared01.fact849 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact290 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact331 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact291 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact332 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact292 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic55 _ _ _ Shared03.fact327 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact293 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact294 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact334 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact295 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact333 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact296 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h607 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h608 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared03.fact955 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact297 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic57 _ _ _ fact296 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact298 : ¬(CompactSpace (sp67)) :=
  have _h613 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h614 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared03.fact963 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact299 : ¬(CompactSpace (sp66)) :=
  propLogic57 _ _ _ fact298 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact300 : ¬(LocallyCompactSpace (sp67)) :=
  have _h619 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h620 : Nonempty ℚ := inferInstance
  propLogic45 _ _ _ Shared03.fact731 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact301 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic57 _ _ _ fact300 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact302 : ¬(PrespectralSpace (sp67)) :=
  have _h625 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h626 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared03.fact952 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact303 : ¬(PrespectralSpace (sp66)) :=
  propLogic57 _ _ _ fact302 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact304 : ¬(TopologyByExample.CoherentSpace (sp66)) :=
  propLogic57 _ _ _ Shared01.fact845 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact305 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h633 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h634 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared03.fact964 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact306 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic57 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact307 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic55 _ _ _ Shared02.fact527 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact308 : ¬(Finite (sp66)) :=
  propLogic55 _ _ _ Shared03.fact354 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact309 : Countable (sp66) :=
  propLogic62 _ _ _ Shared03.fact336 Shared01.fact846 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact310 : FirstCountableTopology (sp67) :=
  propLogic11 _ _ _ Shared02.fact827 Shared03.fact960 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact311 : FirstCountableTopology (sp66) :=
  propLogic62 _ _ _ Shared03.fact357 fact310 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact312 : SecondCountableTopology (sp67) :=
  propLogic11 _ _ _ Shared03.fact920 Shared03.fact969 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact313 : SecondCountableTopology (sp66) :=
  propLogic62 _ _ _ Shared03.fact356 fact312 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact314 : ¬(BaireSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact339 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact315 : T0Space (sp66) :=
  propLogic62 _ _ _ Shared03.fact367 Shared01.fact858 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact316 : ¬(AlexandrovDiscrete (sp67)) :=
  have _h656 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h657 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared03.fact941 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact317 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h660 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h661 : Nonempty ℚ := inferInstance
  propLogic46 _ _ _ _ _ Shared03.fact967 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact318 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h664 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h665 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared03.fact944 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact319 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h668 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h669 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared03.fact943 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact320 : ¬(Finite (sp67)) :=
  have _h672 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h673 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared01.fact880 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact321 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact322 : ¬(T1Space (sp18)) :=
  propLogic66 _ _ _ Shared01.fact606 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact323 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic66 _ _ _ Shared01.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact324 : ¬(T2Space (sp18)) :=
  propLogic66 _ _ _ Shared01.fact743 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact325 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic57 _ _ _ Shared03.fact924 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact326 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic65 _ _ _ fact325 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact327 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic57 _ _ _ Shared03.fact939 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic65 _ _ _ fact327 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact329 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic57 _ _ _ Shared03.fact933 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic65 _ _ _ fact329 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact331 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic66 _ _ _ Shared03.fact554 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic57 _ _ _ Shared03.fact932 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact333 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic65 _ _ _ fact332 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact334 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic57 _ _ _ fact264 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact335 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic65 _ _ _ fact334 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact336 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic57 _ _ _ fact266 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact337 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic65 _ _ _ fact336 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact338 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic25 _ _ _ Shared02.fact820 Shared03.fact308 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact339 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic62 _ _ _ Shared03.fact162 fact338 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact340 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact581 fact339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact341 : ¬(CompactSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact342 : ¬(CompactSpace (sp18)) :=
  propLogic65 _ _ _ fact341 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact343 : LocallyCompactSpace (sp63) :=
  propLogic25 _ _ _ Shared02.fact819 Shared03.fact307 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact344 : LocallyCompactSpace (sp44) :=
  propLogic62 _ _ _ Shared03.fact161 fact343 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact345 : LocallyCompactSpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact562 fact344 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact346 : PrespectralSpace (sp63) :=
  propLogic25 _ _ _ Shared02.fact817 Shared03.fact306 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact347 : PrespectralSpace (sp44) :=
  propLogic62 _ _ _ Shared03.fact159 fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact348 : PrespectralSpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact577 fact347 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact349 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic57 _ _ _ Shared03.fact917 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact350 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic65 _ _ _ fact349 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact351 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact352 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic65 _ _ _ fact351 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic66 _ _ _ Shared01.fact747 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact354 : ¬(Finite (sp18)) :=
  propLogic66 _ _ _ Shared01.fact725 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact355 : Countable (sp44) :=
  propLogic62 _ _ _ Shared03.fact163 Shared03.fact923 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact356 : Countable (sp18) :=
  propLogic64 _ _ _ Shared03.fact592 fact355 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact357 : FirstCountableTopology (sp44) :=
  propLogic62 _ _ _ Shared03.fact166 fact279 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact358 : FirstCountableTopology (sp18) :=
  propLogic64 _ _ _ Shared03.fact594 fact357 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact359 : SecondCountableTopology (sp44) :=
  propLogic62 _ _ _ Shared03.fact176 fact281 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact360 : SecondCountableTopology (sp18) :=
  propLogic64 _ _ _ Shared03.fact593 fact359 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact361 : ¬(BaireSpace (sp44)) :=
  propLogic57 _ _ _ Shared03.fact915 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact362 : ¬(BaireSpace (sp18)) :=
  propLogic65 _ _ _ fact361 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact363 : T0Space (sp44) :=
  propLogic62 _ _ _ Shared03.fact179 Shared03.fact936 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact364 : T0Space (sp18) :=
  propLogic64 _ _ _ Shared03.fact552 fact363 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact365 : TopologyByExample.TDSpace (sp44) :=
  propLogic62 _ _ _ Shared03.fact180 Shared03.fact934 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact366 : ¬(T1Space (sp44)) :=
  propLogic55 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact367 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact368 : ¬(T2Space (sp44)) :=
  propLogic55 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact369 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic57 _ _ _ fact261 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact370 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact371 : ¬(Finite (sp44)) :=
  propLogic55 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact372 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic55 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact373 : ¬(T1Space (sp41)) :=
  propLogic55 _ _ _ Shared01.fact606 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic55 _ _ _ Shared01.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact375 : ¬(T2Space (sp41)) :=
  propLogic55 _ _ _ Shared01.fact743 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact376 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic57 _ _ _ Shared03.fact924 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic57 _ _ _ Shared03.fact939 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic57 _ _ _ Shared03.fact933 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic55 _ _ _ Shared03.fact554 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact380 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic57 _ _ _ Shared03.fact932 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic57 _ _ _ fact264 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic57 _ _ _ fact266 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact383 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic62 _ _ _ Shared03.fact581 fact338 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact384 : CompactSpace (sp41) :=
  propLogic62 _ _ _ Shared03.fact574 Shared03.fact919 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact385 : LocallyCompactSpace (sp41) :=
  propLogic62 _ _ _ Shared03.fact562 fact343 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact386 : PrespectralSpace (sp41) :=
  propLogic62 _ _ _ Shared03.fact577 fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact387 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic57 _ _ _ Shared03.fact917 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic57 _ _ _ fact273 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic55 _ _ _ Shared01.fact747 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact390 : ¬(Finite (sp41)) :=
  propLogic55 _ _ _ Shared01.fact725 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact391 : Countable (sp41) :=
  propLogic62 _ _ _ Shared03.fact592 Shared03.fact923 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact392 : FirstCountableTopology (sp41) :=
  propLogic62 _ _ _ Shared03.fact594 fact279 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact393 : SecondCountableTopology (sp41) :=
  propLogic62 _ _ _ Shared03.fact593 fact281 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact394 : ¬(BaireSpace (sp41)) :=
  propLogic57 _ _ _ Shared03.fact915 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact395 : T0Space (sp41) :=
  propLogic62 _ _ _ Shared03.fact552 Shared03.fact936 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact396 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact397 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic57 _ _ _ fact396 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact398 : ¬(T1Space (sp1)) :=
  propLogic55 _ _ _ Shared00.fact739 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact399 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact718 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact400 : ¬(T2Space (sp1)) :=
  propLogic55 _ _ _ Shared00.fact741 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact401 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact713 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact402 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact742 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact403 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact736 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact404 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic65 _ _ _ Shared01.fact774 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact405 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic57 _ _ _ fact404 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact406 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic64 _ _ _ fact8 Shared01.fact796 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact407 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic62 _ _ _ Shared00.fact732 fact406 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact408 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact777 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact409 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic57 _ _ _ fact408 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact410 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic66 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact411 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic57 _ _ _ fact410 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact412 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic64 _ _ _ fact18 Shared01.fact790 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact413 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic62 _ _ _ Shared00.fact710 fact412 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact414 : ¬(CompactSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact702 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact415 : LocallyCompactSpace (sp28) :=
  propLogic64 _ _ _ fact17 Shared01.fact794 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact416 : LocallyCompactSpace (sp1) :=
  propLogic62 _ _ _ Shared00.fact719 fact415 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact417 : ¬(PrespectralSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact788 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact418 : ¬(PrespectralSpace (sp1)) :=
  propLogic57 _ _ _ fact417 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact419 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact785 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact420 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic57 _ _ _ fact419 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact721 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact745 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact423 : ¬(Finite (sp1)) :=
  propLogic55 _ _ _ Shared00.fact714 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact424 : ¬(Countable (sp1)) :=
  propLogic55 _ _ _ Shared00.fact712 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact425 : ¬(FirstCountableTopology (sp28)) :=
  propLogic66 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact426 : ¬(FirstCountableTopology (sp1)) :=
  propLogic57 _ _ _ fact425 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact427 : ¬(SecondCountableTopology (sp1)) :=
  propLogic55 _ _ _ Shared00.fact735 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact428 : BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instBaireSpace
private theorem fact429 : BaireSpace (sp28) :=
  propLogic64 _ _ _ fact428 Shared01.fact783 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact430 : BaireSpace (sp1) :=
  propLogic62 _ _ _ Shared00.fact699 fact429 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact431 : T0Space (sp28) :=
  propLogic64 _ _ _ fact38 Shared01.fact799 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact432 : T0Space (sp1) :=
  propLogic62 _ _ _ Shared00.fact738 fact431 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact433 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic65 _ _ _ fact396 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact434 : ¬(T1Space (sp61)) :=
  have _h902 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h903 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact832 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact435 : ¬(T1Space (sp28)) :=
  propLogic65 _ _ _ fact434 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact436 : ¬(T1Space (sp14)) :=
  propLogic65 _ _ _ fact435 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact437 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h910 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h911 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic48 _ _ _ Shared03.fact810 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact438 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic65 _ _ _ fact437 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact439 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic65 _ _ _ fact438 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact440 : ¬(T2Space (sp61)) :=
  have _h918 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h919 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact834 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact441 : ¬(T2Space (sp28)) :=
  propLogic65 _ _ _ fact440 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact442 : ¬(T2Space (sp14)) :=
  propLogic65 _ _ _ fact441 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact443 : TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instDSpace
private theorem fact444 : TopologyByExample.DSpace (sp28) :=
  propLogic64 _ _ _ fact443 Shared01.fact791 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact445 : TopologyByExample.DSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact804 fact444 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact446 : TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instSoberSpace
private theorem fact447 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic4 _ _ fact446 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact448 : TopologyByExample.SoberSpace (sp61) :=
  propLogic11 _ _ _ Shared03.fact819 Shared01.fact781 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact449 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic4 _ _ fact448 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact450 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic64 _ _ _ fact447 fact449 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact451 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact783 fact450 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact452 : TopologyByExample.SoberSpace (sp28) :=
  propLogic64 _ _ _ fact446 fact448 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact453 : TopologyByExample.SoberSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact820 fact452 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact454 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic65 _ _ _ fact404 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact455 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic64 _ _ _ Shared02.fact121 fact406 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact456 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic65 _ _ _ fact408 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact457 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic65 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact458 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact798 fact412 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact459 : ¬(CompactSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact791 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact460 : LocallyCompactSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact780 fact415 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact461 : ¬(PrespectralSpace (sp14)) :=
  propLogic65 _ _ _ fact417 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact462 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic65 _ _ _ fact419 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact463 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact813 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact464 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h964 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h965 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact839 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact465 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic65 _ _ _ fact464 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact466 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic65 _ _ _ fact465 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact467 : ¬(Finite (sp14)) :=
  propLogic66 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact468 : ¬(Countable (sp14)) :=
  propLogic66 _ _ _ Shared03.fact800 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact469 : ¬(FirstCountableTopology (sp14)) :=
  propLogic65 _ _ _ fact425 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact470 : ¬(SecondCountableTopology (sp14)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact471 : BaireSpace (sp14) :=
  propLogic64 _ _ _ Shared02.fact102 fact429 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact472 : T0Space (sp14) :=
  propLogic64 _ _ _ Shared03.fact824 fact431 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact473 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic57 _ _ _ fact396 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact474 : ¬(T1Space (sp5)) :=
  propLogic55 _ _ _ Shared03.fact1164 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact475 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic55 _ _ _ Shared03.fact1150 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact476 : ¬(T2Space (sp5)) :=
  propLogic55 _ _ _ Shared03.fact1166 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact477 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic55 _ _ _ Shared03.fact1144 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact478 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic55 _ _ _ Shared03.fact1159 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact479 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic55 _ _ _ Shared03.fact1160 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact480 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic57 _ _ _ fact404 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact481 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic62 _ _ _ Shared03.fact1153 fact406 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact482 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic57 _ _ _ fact408 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact483 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic57 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact484 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic62 _ _ _ Shared03.fact1142 fact412 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact485 : CompactSpace (sp28) :=
  propLogic64 _ _ _ fact128 Shared01.fact787 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact486 : CompactSpace (sp5) :=
  propLogic62 _ _ _ Shared03.fact1136 fact485 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact487 : LocallyCompactSpace (sp5) :=
  propLogic62 _ _ _ Shared03.fact1141 fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact488 : ¬(PrespectralSpace (sp5)) :=
  propLogic57 _ _ _ fact417 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact489 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic57 _ _ _ fact419 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact490 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact795 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact491 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic57 _ _ _ fact490 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact492 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic55 _ _ _ Shared03.fact1170 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact493 : ¬(Finite (sp5)) :=
  propLogic55 _ _ _ Shared03.fact1146 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact494 : ¬(Countable (sp61)) :=
  have _h1026 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1027 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact772 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact495 : ¬(Countable (sp28)) :=
  propLogic65 _ _ _ fact494 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact496 : ¬(Countable (sp5)) :=
  propLogic57 _ _ _ fact495 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact497 : ¬(FirstCountableTopology (sp5)) :=
  propLogic57 _ _ _ fact425 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact498 : ¬(SecondCountableTopology (sp28)) :=
  propLogic66 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact499 : ¬(SecondCountableTopology (sp5)) :=
  propLogic57 _ _ _ fact498 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact500 : BaireSpace (sp5) :=
  propLogic62 _ _ _ Shared03.fact1130 fact429 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact501 : T0Space (sp5) :=
  propLogic62 _ _ _ Shared03.fact1158 fact431 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact502 : ¬(Finite (sp61)) :=
  have _h1043 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1044 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic44 _ _ _ Shared00.fact308 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact503 : ¬(Finite (sp28)) :=
  propLogic65 _ _ _ fact502 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact504 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic57 _ _ _ fact66 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact505 : ¬(T1Space (sp16)) :=
  propLogic55 _ _ _ Shared03.fact1164 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact506 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic55 _ _ _ Shared03.fact1150 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact507 : ¬(T2Space (sp16)) :=
  propLogic55 _ _ _ Shared03.fact1166 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact508 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic55 _ _ _ Shared03.fact1144 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact509 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic55 _ _ _ Shared03.fact1159 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact510 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic55 _ _ _ Shared03.fact1160 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact511 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic57 _ _ _ fact75 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact512 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic62 _ _ _ Shared03.fact1153 fact77 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact513 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic57 _ _ _ fact80 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact514 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic57 _ _ _ fact82 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact515 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic62 _ _ _ Shared03.fact1142 fact84 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact516 : ¬(CompactSpace (sp16)) :=
  propLogic57 _ _ _ fact86 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact517 : LocallyCompactSpace (sp16) :=
  propLogic62 _ _ _ Shared03.fact1141 fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact518 : PrespectralSpace (sp16) :=
  propLogic62 _ _ _ Shared03.fact1138 fact90 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact519 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic57 _ _ _ fact92 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact520 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic57 _ _ _ fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact521 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic55 _ _ _ Shared03.fact1170 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact522 : ¬(Finite (sp16)) :=
  propLogic55 _ _ _ Shared03.fact1146 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact523 : ¬(Countable (sp16)) :=
  propLogic57 _ _ _ fact98 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact524 : ¬(FirstCountableTopology (sp16)) :=
  propLogic57 _ _ _ fact100 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact525 : ¬(SecondCountableTopology (sp16)) :=
  propLogic57 _ _ _ fact102 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact526 : BaireSpace (sp46) :=
  propLogic64 _ _ _ fact428 Shared03.fact784 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact527 : BaireSpace (sp16) :=
  propLogic62 _ _ _ Shared03.fact1130 fact526 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact528 : T0Space (sp16) :=
  propLogic62 _ _ _ Shared03.fact1158 fact105 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact529 : ¬(T1Space (sp46)) :=
  propLogic65 _ _ _ Shared03.fact833 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact530 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic65 _ _ _ Shared03.fact811 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact531 : ¬(T2Space (sp46)) :=
  propLogic65 _ _ _ Shared03.fact835 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact532 : TopologyByExample.DSpace (sp46) :=
  propLogic64 _ _ _ fact443 Shared03.fact805 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact533 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic64 _ _ _ fact447 Shared03.fact836 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact534 : TopologyByExample.SoberSpace (sp46) :=
  propLogic64 _ _ _ fact446 Shared03.fact821 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact535 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic65 _ _ _ Shared03.fact840 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact536 : ¬(Finite (sp46)) :=
  propLogic65 _ _ _ Shared03.fact806 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact537 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic41 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact538 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic65 _ _ _ fact537 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact539 : ¬(T1Space (sp31)) :=
  propLogic66 _ _ _ Shared03.fact832 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact540 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact810 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact541 : ¬(T2Space (sp31)) :=
  propLogic66 _ _ _ Shared03.fact834 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact542 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1144 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact543 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic65 _ _ _ fact542 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact544 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1159 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic65 _ _ _ fact544 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact546 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1160 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact547 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic65 _ _ _ fact546 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact548 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic41 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact549 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic65 _ _ _ fact548 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact550 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic63 _ _ _ Shared03.fact1153 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact551 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic64 _ _ _ Shared02.fact1085 fact550 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact552 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic41 _ _ _ fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact553 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic65 _ _ _ fact552 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact554 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic41 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact555 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic65 _ _ _ fact554 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact556 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic63 _ _ _ Shared03.fact1142 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact557 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic64 _ _ _ Shared03.fact797 fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact558 : CompactSpace (sp54) :=
  propLogic63 _ _ _ Shared03.fact1136 fact128 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact559 : CompactSpace (sp31) :=
  propLogic64 _ _ _ Shared02.fact1011 fact558 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact560 : LocallyCompactSpace (sp54) :=
  propLogic63 _ _ _ Shared03.fact1141 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact561 : LocallyCompactSpace (sp31) :=
  propLogic64 _ _ _ Shared03.fact796 fact560 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact562 : PrespectralSpace (sp54) :=
  propLogic63 _ _ _ Shared03.fact1138 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact563 : PrespectralSpace (sp31) :=
  propLogic64 _ _ _ Shared03.fact793 fact562 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact564 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact788 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact565 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic66 _ _ _ Shared01.fact732 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact566 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact839 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact567 : ¬(Finite (sp31)) :=
  propLogic66 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact568 : ¬(Countable (sp54)) :=
  propLogic41 _ _ _ fact139 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact569 : ¬(Countable (sp31)) :=
  propLogic65 _ _ _ fact568 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact570 : ¬(FirstCountableTopology (sp54)) :=
  propLogic41 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact571 : ¬(FirstCountableTopology (sp31)) :=
  propLogic65 _ _ _ fact570 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact572 : ¬(SecondCountableTopology (sp54)) :=
  propLogic41 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact573 : ¬(SecondCountableTopology (sp31)) :=
  propLogic65 _ _ _ fact572 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact574 : BaireSpace (sp54) :=
  propLogic63 _ _ _ Shared03.fact1130 fact428 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact575 : BaireSpace (sp31) :=
  propLogic64 _ _ _ Shared03.fact776 fact574 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact576 : T0Space (sp54) :=
  propLogic63 _ _ _ Shared03.fact1158 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact577 : T0Space (sp31) :=
  propLogic64 _ _ _ Shared03.fact822 fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact578 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic41 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact579 : ¬(T1Space (sp58)) :=
  propLogic44 _ _ _ Shared03.fact832 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact580 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact810 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact581 : ¬(T2Space (sp58)) :=
  propLogic44 _ _ _ Shared03.fact834 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact582 : TopologyByExample.DSpace (sp58) :=
  propLogic63 _ _ _ Shared03.fact802 fact443 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact583 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic63 _ _ _ Shared00.fact323 fact447 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact584 : TopologyByExample.SoberSpace (sp58) :=
  propLogic63 _ _ _ Shared03.fact819 fact446 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact585 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic41 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact586 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic41 _ _ _ fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact587 : CompactSpace (sp58) :=
  propLogic63 _ _ _ Shared02.fact1011 fact128 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact588 : PrespectralSpace (sp58) :=
  propLogic63 _ _ _ Shared03.fact793 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact589 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic44 _ _ _ Shared01.fact732 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact590 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic44 _ _ _ Shared03.fact839 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact591 : ¬(Finite (sp58)) :=
  propLogic44 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact592 : ¬(Countable (sp58)) :=
  propLogic41 _ _ _ fact139 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact593 : BaireSpace (sp58) :=
  propLogic63 _ _ _ Shared03.fact776 fact428 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact594 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic55 _ _ _ Shared01.fact933 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (sp54)))
private theorem fact595 : ¬(T1Space (sp9)) :=
  propLogic55 _ _ _ Shared01.fact936 («conditional_rule.sum-t1» (X := (sp65)) (Y := (sp54)))
private theorem fact596 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic55 _ _ _ Shared01.fact921 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (sp54)))
private theorem fact597 : ¬(T2Space (sp9)) :=
  propLogic55 _ _ _ Shared01.fact938 («conditional_rule.sum-t2» (X := (sp65)) (Y := (sp54)))
private theorem fact598 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic57 _ _ _ fact542 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (sp54)))
private theorem fact599 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic57 _ _ _ fact544 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (sp54)))
private theorem fact600 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic57 _ _ _ fact546 («conditional_rule.sum-sober» (X := (sp65)) (Y := (sp54)))
private theorem fact601 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic55 _ _ _ Shared01.fact887 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (sp54)))
private theorem fact602 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic62 _ _ _ Shared01.fact929 fact550 («conditional_rule.sum-scott» (X := (sp65)) (Y := (sp54)))
private theorem fact603 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic55 _ _ _ Shared01.fact888 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (sp54)))
private theorem fact604 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic57 _ _ _ fact554 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (sp54)))
private theorem fact605 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic62 _ _ _ Shared01.fact914 fact556 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (sp54)))
private theorem fact606 : ¬(CompactSpace (sp9)) :=
  propLogic55 _ _ _ Shared01.fact908 («conditional_rule.sum-compact» (X := (sp65)) (Y := (sp54)))
private theorem fact607 : LocallyCompactSpace (sp9) :=
  propLogic62 _ _ _ Shared01.fact922 fact560 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (sp54)))
private theorem fact608 : ¬(PrespectralSpace (sp9)) :=
  propLogic55 _ _ _ Shared01.fact909 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (sp54)))
private theorem fact609 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic63 _ _ _ Shared03.fact1134 fact165 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact610 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic62 _ _ _ Shared01.fact905 fact609 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (sp54)))
private theorem fact611 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic55 _ _ _ Shared01.fact924 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (sp54)))
private theorem fact612 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic55 _ _ _ Shared01.fact940 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (sp54)))
private theorem fact613 : ¬(Finite (sp9)) :=
  propLogic55 _ _ _ Shared01.fact917 («conditional_rule.sum-finite» (X := (sp65)) (Y := (sp54)))
private theorem fact614 : ¬(Countable (sp9)) :=
  propLogic55 _ _ _ Shared01.fact916 («conditional_rule.sum-countable» (X := (sp65)) (Y := (sp54)))
private theorem fact615 : ¬(FirstCountableTopology (sp9)) :=
  propLogic57 _ _ _ fact570 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (sp54)))
private theorem fact616 : ¬(SecondCountableTopology (sp9)) :=
  propLogic55 _ _ _ Shared01.fact932 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (sp54)))
private theorem fact617 : BaireSpace (sp9) :=
  propLogic62 _ _ _ Shared01.fact893 fact574 («conditional_rule.sum-baire» (X := (sp65)) (Y := (sp54)))
private theorem fact618 : T0Space (sp9) :=
  propLogic62 _ _ _ Shared01.fact935 fact576 («conditional_rule.sum-t0» (X := (sp65)) (Y := (sp54)))
private theorem fact619 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic57 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact620 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic65 _ _ _ fact619 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact621 : ¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact622 : ¬(T1Space (sp52)) :=
  propLogic57 _ _ _ fact621 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact623 : ¬(T1Space (sp36)) :=
  propLogic65 _ _ _ fact622 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact624 : ¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact625 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic10 _ _ _ fact15 fact624 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact626 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic57 _ _ _ fact625 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact627 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic65 _ _ _ fact626 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact628 : ¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic1 _ _ fact621 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact629 : ¬(T2Space (sp52)) :=
  propLogic57 _ _ _ fact628 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact630 : ¬(T2Space (sp36)) :=
  propLogic65 _ _ _ fact629 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact631 : TopologyByExample.DSpace (sp52) :=
  propLogic62 _ _ _ Shared01.fact780 fact443 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact632 : TopologyByExample.DSpace (sp36) :=
  propLogic64 _ _ _ Shared03.fact804 fact631 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact633 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic62 _ _ _ Shared01.fact782 fact447 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact634 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic64 _ _ _ Shared03.fact783 fact633 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact635 : TopologyByExample.SoberSpace (sp52) :=
  propLogic62 _ _ _ Shared01.fact781 fact446 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact636 : TopologyByExample.SoberSpace (sp36) :=
  propLogic64 _ _ _ Shared03.fact820 fact635 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact637 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic57 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact638 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic65 _ _ _ fact637 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact639 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic62 _ _ _ Shared01.fact928 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact640 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic64 _ _ _ Shared02.fact121 fact639 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact641 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic57 _ _ _ fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact642 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic65 _ _ _ fact641 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact643 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic57 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact644 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic65 _ _ _ fact643 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact645 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic62 _ _ _ Shared01.fact789 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact646 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic64 _ _ _ Shared03.fact798 fact645 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact647 : ¬(CompactSpace (sp36)) :=
  propLogic66 _ _ _ Shared03.fact791 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact648 : LocallyCompactSpace (sp52) :=
  propLogic62 _ _ _ Shared01.fact779 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact649 : LocallyCompactSpace (sp36) :=
  propLogic64 _ _ _ Shared03.fact780 fact648 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact650 : ¬(PrespectralSpace (sp52)) :=
  propLogic55 _ _ _ Shared01.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact651 : ¬(PrespectralSpace (sp36)) :=
  propLogic65 _ _ _ fact650 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact652 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic62 _ _ _ Shared01.fact904 fact165 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact653 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic64 _ _ _ Shared02.fact107 fact652 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact654 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic66 _ _ _ Shared03.fact813 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact655 : ¬(TotallySeparatedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic1 _ _ fact628 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact656 : ¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic6 _ _ _ fact38 fact655 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact657 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic57 _ _ _ fact656 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact658 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic65 _ _ _ fact657 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact659 : ¬(Finite (sp36)) :=
  propLogic66 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact660 : ¬(Countable (sp36)) :=
  propLogic66 _ _ _ Shared03.fact800 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact661 : ¬(FirstCountableTopology (sp52)) :=
  propLogic57 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact662 : ¬(FirstCountableTopology (sp36)) :=
  propLogic65 _ _ _ fact661 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact663 : ¬(SecondCountableTopology (sp36)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact664 : BaireSpace (sp52) :=
  propLogic62 _ _ _ Shared01.fact892 fact428 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact665 : BaireSpace (sp36) :=
  propLogic64 _ _ _ Shared02.fact102 fact664 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact666 : T0Space (sp52) :=
  propLogic62 _ _ _ Shared01.fact770 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact667 : T0Space (sp36) :=
  propLogic64 _ _ _ Shared03.fact824 fact666 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact668 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic65 _ _ _ fact537 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact669 : ¬(T1Space (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1164 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact670 : ¬(T1Space (sp26)) :=
  propLogic65 _ _ _ fact669 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1150 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact672 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic65 _ _ _ fact671 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact673 : ¬(T2Space (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1166 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact674 : ¬(T2Space (sp26)) :=
  propLogic65 _ _ _ fact673 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact675 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic65 _ _ _ fact542 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact676 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic65 _ _ _ fact544 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact677 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic65 _ _ _ fact546 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact678 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic65 _ _ _ fact548 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact679 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic64 _ _ _ Shared01.fact928 fact550 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact680 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic65 _ _ _ fact552 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact681 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic65 _ _ _ fact554 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact682 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic64 _ _ _ Shared01.fact789 fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact683 : CompactSpace (sp26) :=
  propLogic64 _ _ _ Shared01.fact786 fact558 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact684 : LocallyCompactSpace (sp26) :=
  propLogic64 _ _ _ Shared01.fact779 fact560 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact685 : ¬(PrespectralSpace (sp26)) :=
  propLogic66 _ _ _ Shared01.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact686 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic64 _ _ _ Shared01.fact904 fact609 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact687 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic66 _ _ _ Shared01.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact688 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1170 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact689 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic65 _ _ _ fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact690 : ¬(Finite (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1146 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact691 : ¬(Finite (sp26)) :=
  propLogic65 _ _ _ fact690 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact692 : ¬(Countable (sp26)) :=
  propLogic65 _ _ _ fact568 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact693 : ¬(FirstCountableTopology (sp26)) :=
  propLogic65 _ _ _ fact570 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact694 : ¬(SecondCountableTopology (sp26)) :=
  propLogic65 _ _ _ fact572 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact695 : BaireSpace (sp26) :=
  propLogic64 _ _ _ Shared01.fact892 fact574 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact696 : T0Space (sp26) :=
  propLogic64 _ _ _ Shared01.fact770 fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact697 : CompactSpace (sp52) :=
  propLogic62 _ _ _ Shared01.fact786 fact128 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact698 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic55 _ _ _ Shared01.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact699 : ¬(Finite (sp52)) :=
  propLogic57 _ _ _ fact624 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact700 : ¬(Countable (sp52)) :=
  propLogic57 _ _ _ fact139 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact701 : ¬(SecondCountableTopology (sp52)) :=
  propLogic57 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact702 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic65 _ _ _ fact537 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact703 : ¬(T1Space (sp39)) :=
  propLogic65 _ _ _ fact669 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact704 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic65 _ _ _ fact671 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact705 : ¬(T2Space (sp39)) :=
  propLogic65 _ _ _ fact673 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact706 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic65 _ _ _ fact542 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact707 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic65 _ _ _ fact544 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact708 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic65 _ _ _ fact546 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact709 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic65 _ _ _ fact548 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact710 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic64 _ _ _ Shared02.fact121 fact550 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact711 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic65 _ _ _ fact552 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact712 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic65 _ _ _ fact554 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact713 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact798 fact556 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact714 : ¬(CompactSpace (sp39)) :=
  propLogic66 _ _ _ Shared03.fact791 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact715 : LocallyCompactSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact780 fact560 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact716 : PrespectralSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact794 fact562 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact717 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic64 _ _ _ Shared02.fact107 fact609 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact718 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic66 _ _ _ Shared03.fact813 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact719 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic65 _ _ _ fact688 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact720 : ¬(Finite (sp39)) :=
  propLogic66 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact721 : ¬(Countable (sp39)) :=
  propLogic66 _ _ _ Shared03.fact800 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact722 : ¬(FirstCountableTopology (sp39)) :=
  propLogic65 _ _ _ fact570 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact723 : ¬(SecondCountableTopology (sp39)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact724 : BaireSpace (sp39) :=
  propLogic64 _ _ _ Shared02.fact102 fact574 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact725 : T0Space (sp39) :=
  propLogic64 _ _ _ Shared03.fact824 fact576 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact726 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic57 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact727 : ¬(T1Space (sp64)) :=
  propLogic57 _ _ _ fact621 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact728 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic57 _ _ _ fact625 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact729 : ¬(T2Space (sp64)) :=
  propLogic57 _ _ _ fact628 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact730 : TopologyByExample.DSpace (sp64) :=
  propLogic62 _ _ _ Shared03.fact804 fact443 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact731 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic62 _ _ _ Shared03.fact783 fact447 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact732 : TopologyByExample.SoberSpace (sp64) :=
  propLogic62 _ _ _ Shared03.fact820 fact446 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact733 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic57 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact734 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic62 _ _ _ Shared02.fact121 fact8 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact735 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic57 _ _ _ fact79 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact736 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic57 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact737 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic62 _ _ _ Shared03.fact798 fact18 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact738 : ¬(CompactSpace (sp64)) :=
  propLogic55 _ _ _ Shared03.fact791 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact739 : LocallyCompactSpace (sp64) :=
  propLogic62 _ _ _ Shared03.fact780 fact17 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact740 : PrespectralSpace (sp64) :=
  propLogic62 _ _ _ Shared03.fact794 fact16 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact741 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic62 _ _ _ Shared02.fact107 fact165 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact742 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic55 _ _ _ Shared03.fact813 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact743 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic57 _ _ _ fact656 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact744 : ¬(Finite (sp64)) :=
  propLogic55 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact745 : ¬(Countable (sp64)) :=
  propLogic55 _ _ _ Shared03.fact800 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact746 : ¬(FirstCountableTopology (sp64)) :=
  propLogic57 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact747 : ¬(SecondCountableTopology (sp64)) :=
  propLogic55 _ _ _ Shared03.fact817 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact748 : BaireSpace (sp64) :=
  propLogic62 _ _ _ Shared02.fact102 fact428 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact749 : T0Space (sp64) :=
  propLogic62 _ _ _ Shared03.fact824 fact38 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact750 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic65 _ _ _ fact537 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact751 : ¬(T1Space (sp13)) :=
  propLogic66 _ _ _ Shared02.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic66 _ _ _ Shared02.fact169 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact753 : ¬(T2Space (sp13)) :=
  propLogic66 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact754 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic65 _ _ _ fact542 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact755 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic65 _ _ _ fact544 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact756 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic65 _ _ _ fact546 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact757 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic65 _ _ _ fact548 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact758 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic64 _ _ _ Shared02.fact174 fact550 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic65 _ _ _ fact552 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic65 _ _ _ fact554 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic64 _ _ _ Shared02.fact155 fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact762 : CompactSpace (sp13) :=
  propLogic64 _ _ _ Shared02.fact146 fact558 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact763 : LocallyCompactSpace (sp13) :=
  propLogic64 _ _ _ Shared02.fact170 fact560 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact764 : PrespectralSpace (sp13) :=
  propLogic64 _ _ _ Shared02.fact150 fact562 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact765 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic64 _ _ _ Shared02.fact143 fact609 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact766 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic66 _ _ _ Shared02.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic66 _ _ _ Shared02.fact202 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact768 : ¬(Finite (sp13)) :=
  propLogic66 _ _ _ Shared02.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact769 : ¬(Countable (sp13)) :=
  propLogic66 _ _ _ Shared02.fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact770 : ¬(FirstCountableTopology (sp13)) :=
  propLogic65 _ _ _ fact570 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact771 : ¬(SecondCountableTopology (sp13)) :=
  propLogic66 _ _ _ Shared02.fact176 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact772 : BaireSpace (sp13) :=
  propLogic64 _ _ _ Shared02.fact139 fact574 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact773 : T0Space (sp13) :=
  propLogic64 _ _ _ Shared02.fact188 fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact774 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic41 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact775 : ¬(T1Space (sp43)) :=
  propLogic44 _ _ _ Shared02.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact776 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic44 _ _ _ Shared02.fact169 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact777 : ¬(T2Space (sp43)) :=
  propLogic44 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact778 : TopologyByExample.DSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact158 fact443 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact779 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact195 fact447 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact780 : TopologyByExample.SoberSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact181 fact446 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact781 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic41 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact782 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact174 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact783 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic41 _ _ _ fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact784 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic41 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact785 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact155 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact786 : CompactSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact146 fact128 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact787 : LocallyCompactSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact170 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact788 : PrespectralSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact150 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact789 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact143 fact165 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact790 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic44 _ _ _ Shared02.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact791 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic44 _ _ _ Shared02.fact202 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact792 : ¬(Finite (sp43)) :=
  propLogic44 _ _ _ Shared02.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact793 : ¬(Countable (sp43)) :=
  propLogic44 _ _ _ Shared02.fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact794 : ¬(FirstCountableTopology (sp43)) :=
  propLogic41 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact795 : ¬(SecondCountableTopology (sp43)) :=
  propLogic44 _ _ _ Shared02.fact176 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact796 : BaireSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact139 fact428 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact797 : T0Space (sp43) :=
  propLogic63 _ _ _ Shared02.fact188 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact798 : TopologicalSpace.NoetherianSpace (sp54) :=
  propLogic63 _ _ _ Shared03.fact1133 fact15 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact799 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact914 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact800 : ¬(T1Space (sp2)) :=
  propLogic55 _ _ _ Shared02.fact917 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact801 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact908 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact802 : ¬(T2Space (sp2)) :=
  propLogic55 _ _ _ Shared02.fact919 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact803 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact1144 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact804 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic57 _ _ _ fact803 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact805 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact1159 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact806 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic57 _ _ _ fact805 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact807 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact1160 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact808 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic57 _ _ _ fact807 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact809 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic55 _ _ _ Shared02.fact888 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact810 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic62 _ _ _ Shared03.fact1153 Shared01.fact796 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact811 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic62 _ _ _ Shared02.fact912 fact810 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact812 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact891 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact813 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact894 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact814 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic62 _ _ _ Shared03.fact1142 Shared01.fact790 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact815 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic62 _ _ _ Shared02.fact900 fact814 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact816 : ¬(CompactSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact895 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact817 : LocallyCompactSpace (sp33) :=
  propLogic62 _ _ _ Shared03.fact1141 Shared01.fact794 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact818 : LocallyCompactSpace (sp2) :=
  propLogic62 _ _ _ Shared02.fact909 fact817 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact819 : ¬(PrespectralSpace (sp33)) :=
  propLogic57 _ _ _ Shared01.fact788 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact820 : ¬(PrespectralSpace (sp2)) :=
  propLogic57 _ _ _ fact819 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact821 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic57 _ _ _ Shared01.fact785 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact822 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic57 _ _ _ fact821 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact823 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact910 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact824 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact922 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact825 : ¬(Finite (sp2)) :=
  propLogic55 _ _ _ Shared02.fact902 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact826 : ¬(Countable (sp2)) :=
  propLogic55 _ _ _ Shared02.fact901 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact827 : FirstCountableTopology (sp33) :=
  propLogic62 _ _ _ Shared03.fact1148 Shared01.fact793 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact828 : FirstCountableTopology (sp2) :=
  propLogic62 _ _ _ Shared02.fact905 fact827 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact829 : ¬(SecondCountableTopology (sp2)) :=
  propLogic55 _ _ _ Shared02.fact913 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact830 : BaireSpace (sp33) :=
  propLogic62 _ _ _ Shared03.fact1130 Shared01.fact783 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact831 : BaireSpace (sp2) :=
  propLogic62 _ _ _ Shared02.fact893 fact830 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact832 : T0Space (sp33) :=
  propLogic62 _ _ _ Shared03.fact1158 Shared01.fact799 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact833 : T0Space (sp2) :=
  propLogic62 _ _ _ Shared02.fact915 fact832 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact834 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic65 _ _ _ Shared01.fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact835 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic65 _ _ _ fact834 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact836 : ¬(T1Space (sp30)) :=
  propLogic65 _ _ _ fact434 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact837 : ¬(T1Space (sp15)) :=
  propLogic65 _ _ _ fact836 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact838 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic65 _ _ _ fact437 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact839 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic65 _ _ _ fact838 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact840 : ¬(T2Space (sp30)) :=
  propLogic65 _ _ _ fact440 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact841 : ¬(T2Space (sp15)) :=
  propLogic65 _ _ _ fact840 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact842 : TopologyByExample.DSpace (sp30) :=
  propLogic64 _ _ _ Shared03.fact1172 Shared01.fact791 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact843 : TopologyByExample.DSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact804 fact842 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact844 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic64 _ _ _ Shared03.fact631 fact449 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact845 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact783 fact844 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact846 : TopologyByExample.SoberSpace (sp30) :=
  propLogic64 _ _ _ Shared03.fact630 fact448 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact847 : TopologyByExample.SoberSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact820 fact846 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact848 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic65 _ _ _ Shared01.fact774 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact849 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic65 _ _ _ fact848 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact850 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic64 _ _ _ Shared03.fact1120 Shared01.fact796 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact851 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic64 _ _ _ Shared02.fact121 fact850 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact852 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic65 _ _ _ Shared01.fact777 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact853 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic65 _ _ _ fact852 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact854 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic66 _ _ _ Shared03.fact624 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact855 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic65 _ _ _ fact854 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact856 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic64 _ _ _ Shared03.fact639 Shared01.fact790 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact857 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact798 fact856 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact858 : ¬(CompactSpace (sp15)) :=
  propLogic66 _ _ _ Shared03.fact791 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact859 : LocallyCompactSpace (sp30) :=
  propLogic64 _ _ _ Shared03.fact629 Shared01.fact794 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact860 : LocallyCompactSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact780 fact859 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact861 : ¬(PrespectralSpace (sp30)) :=
  propLogic65 _ _ _ Shared01.fact788 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact862 : ¬(PrespectralSpace (sp15)) :=
  propLogic65 _ _ _ fact861 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact863 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic65 _ _ _ Shared01.fact785 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact864 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic65 _ _ _ fact863 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact865 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic66 _ _ _ Shared03.fact813 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact866 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic65 _ _ _ fact464 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact867 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic65 _ _ _ fact866 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact868 : ¬(Finite (sp15)) :=
  propLogic66 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact869 : ¬(Countable (sp15)) :=
  propLogic66 _ _ _ Shared03.fact800 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact870 : FirstCountableTopology (sp30) :=
  propLogic64 _ _ _ Shared03.fact643 Shared01.fact793 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact871 : FirstCountableTopology (sp15) :=
  propLogic64 _ _ _ Shared03.fact808 fact870 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact872 : ¬(SecondCountableTopology (sp15)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact873 : BaireSpace (sp30) :=
  propLogic64 _ _ _ Shared03.fact1129 Shared01.fact783 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact874 : BaireSpace (sp15) :=
  propLogic64 _ _ _ Shared02.fact102 fact873 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact875 : T0Space (sp30) :=
  propLogic64 _ _ _ Shared03.fact620 Shared01.fact799 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact876 : T0Space (sp15) :=
  propLogic64 _ _ _ Shared03.fact824 fact875 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact877 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic57 _ _ _ Shared01.fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact878 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic65 _ _ _ fact877 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact879 : ¬(T1Space (sp33)) :=
  propLogic55 _ _ _ Shared03.fact1164 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact880 : ¬(T1Space (sp19)) :=
  propLogic65 _ _ _ fact879 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact1150 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact882 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic65 _ _ _ fact881 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact883 : ¬(T2Space (sp33)) :=
  propLogic55 _ _ _ Shared03.fact1166 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact884 : ¬(T2Space (sp19)) :=
  propLogic65 _ _ _ fact883 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact885 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic65 _ _ _ fact803 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact886 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic65 _ _ _ fact805 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact887 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic65 _ _ _ fact807 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact888 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic57 _ _ _ Shared01.fact774 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact889 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic65 _ _ _ fact888 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact890 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic64 _ _ _ Shared02.fact121 fact810 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact891 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic57 _ _ _ Shared01.fact777 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact892 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic65 _ _ _ fact891 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact893 : TopologyByExample.CSpace (sp33) :=
  propLogic62 _ _ _ Shared02.fact285 Shared01.fact784 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact894 : TopologyByExample.CSpace (sp19) :=
  propLogic64 _ _ _ Shared03.fact786 fact893 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact895 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic64 _ _ _ Shared03.fact798 fact814 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact896 : ¬(CompactSpace (sp19)) :=
  propLogic66 _ _ _ Shared03.fact791 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact897 : LocallyCompactSpace (sp19) :=
  propLogic64 _ _ _ Shared03.fact780 fact817 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact898 : ¬(PrespectralSpace (sp19)) :=
  propLogic65 _ _ _ fact819 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact899 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic65 _ _ _ fact821 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact900 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic66 _ _ _ Shared03.fact813 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact901 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact1170 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact902 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic65 _ _ _ fact901 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact903 : ¬(Finite (sp19)) :=
  propLogic66 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact904 : ¬(Countable (sp19)) :=
  propLogic66 _ _ _ Shared03.fact800 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact905 : FirstCountableTopology (sp19) :=
  propLogic64 _ _ _ Shared03.fact808 fact827 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact906 : ¬(SecondCountableTopology (sp19)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact907 : BaireSpace (sp19) :=
  propLogic64 _ _ _ Shared02.fact102 fact830 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact908 : T0Space (sp19) :=
  propLogic64 _ _ _ Shared03.fact824 fact832 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact909 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic65 _ _ _ Shared01.fact798 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact910 : ¬(T1Space (sp49)) :=
  propLogic65 _ _ _ fact434 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact911 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic65 _ _ _ fact437 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact912 : ¬(T2Space (sp49)) :=
  propLogic65 _ _ _ fact440 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact913 : TopologyByExample.DSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact804 Shared01.fact791 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact914 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact783 fact449 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact915 : TopologyByExample.SoberSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact820 fact448 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact916 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic65 _ _ _ Shared01.fact774 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact917 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic64 _ _ _ Shared02.fact121 Shared01.fact796 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact918 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic65 _ _ _ Shared01.fact777 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact919 : TopologyByExample.CSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact786 Shared01.fact784 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact920 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact798 Shared01.fact790 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact921 : ¬(CompactSpace (sp49)) :=
  propLogic66 _ _ _ Shared03.fact791 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact922 : LocallyCompactSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact780 Shared01.fact794 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact923 : ¬(PrespectralSpace (sp49)) :=
  propLogic65 _ _ _ Shared01.fact788 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact924 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic65 _ _ _ Shared01.fact785 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact925 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic66 _ _ _ Shared03.fact813 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact926 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic65 _ _ _ fact464 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact927 : ¬(Finite (sp49)) :=
  propLogic66 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact928 : ¬(Countable (sp49)) :=
  propLogic66 _ _ _ Shared03.fact800 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact929 : FirstCountableTopology (sp49) :=
  propLogic64 _ _ _ Shared03.fact808 Shared01.fact793 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact930 : ¬(SecondCountableTopology (sp49)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact931 : BaireSpace (sp49) :=
  propLogic64 _ _ _ Shared02.fact102 Shared01.fact783 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact932 : T0Space (sp49) :=
  propLogic64 _ _ _ Shared03.fact824 Shared01.fact799 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact933 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic57 _ _ _ fact834 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact934 : ¬(T1Space (sp3)) :=
  propLogic55 _ _ _ Shared02.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic55 _ _ _ Shared02.fact169 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact936 : ¬(T2Space (sp3)) :=
  propLogic55 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact937 : TopologyByExample.DSpace (sp3) :=
  propLogic62 _ _ _ Shared02.fact158 fact842 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact938 : TopologyByExample.WellFilteredSpace (sp3) :=
  propLogic62 _ _ _ Shared02.fact195 fact844 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact939 : TopologyByExample.SoberSpace (sp3) :=
  propLogic62 _ _ _ Shared02.fact181 fact846 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic57 _ _ _ fact848 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact941 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic62 _ _ _ Shared02.fact174 fact850 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic57 _ _ _ fact852 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic57 _ _ _ fact854 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact944 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic62 _ _ _ Shared02.fact155 fact856 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact945 : CompactSpace (sp30) :=
  propLogic64 _ _ _ Shared03.fact636 Shared01.fact787 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact946 : CompactSpace (sp3) :=
  propLogic62 _ _ _ Shared02.fact146 fact945 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact947 : LocallyCompactSpace (sp3) :=
  propLogic62 _ _ _ Shared02.fact170 fact859 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact948 : ¬(PrespectralSpace (sp3)) :=
  propLogic57 _ _ _ fact861 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact949 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic57 _ _ _ fact863 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact950 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic55 _ _ _ Shared02.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact951 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic55 _ _ _ Shared02.fact202 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact952 : ¬(Finite (sp3)) :=
  propLogic55 _ _ _ Shared02.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact953 : ¬(Countable (sp3)) :=
  propLogic55 _ _ _ Shared02.fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact954 : FirstCountableTopology (sp3) :=
  propLogic62 _ _ _ Shared02.fact164 fact870 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact955 : ¬(SecondCountableTopology (sp3)) :=
  propLogic55 _ _ _ Shared02.fact176 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact956 : BaireSpace (sp3) :=
  propLogic62 _ _ _ Shared02.fact139 fact873 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact957 : T0Space (sp3) :=
  propLogic62 _ _ _ Shared02.fact188 fact875 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact958 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic66 _ _ _ Shared01.fact797 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact959 : ¬(T1Space (sp24)) :=
  propLogic65 _ _ _ Shared02.fact479 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact960 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic65 _ _ _ Shared02.fact468 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact961 : ¬(T2Space (sp24)) :=
  propLogic65 _ _ _ Shared02.fact480 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact962 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic65 _ _ _ Shared02.fact464 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact963 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic65 _ _ _ Shared02.fact481 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact964 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic65 _ _ _ Shared02.fact474 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact965 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic66 _ _ _ Shared01.fact773 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact966 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic65 _ _ _ Shared02.fact472 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact967 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic66 _ _ _ Shared01.fact776 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact968 : TopologyByExample.CSpace (sp24) :=
  propLogic64 _ _ _ Shared01.fact778 Shared02.fact454 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact969 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic64 _ _ _ Shared01.fact789 Shared02.fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact970 : CompactSpace (sp24) :=
  propLogic64 _ _ _ Shared01.fact786 Shared02.fact458 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact971 : LocallyCompactSpace (sp24) :=
  propLogic64 _ _ _ Shared01.fact779 Shared02.fact469 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact972 : ¬(PrespectralSpace (sp24)) :=
  propLogic66 _ _ _ Shared01.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact973 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic65 _ _ _ Shared02.fact456 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact974 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic65 _ _ _ Shared02.fact471 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact975 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic65 _ _ _ Shared02.fact482 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact976 : ¬(Finite (sp24)) :=
  propLogic65 _ _ _ Shared02.fact465 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact977 : ¬(Countable (sp24)) :=
  propLogic65 _ _ _ Shared02.fact463 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact978 : FirstCountableTopology (sp24) :=
  propLogic64 _ _ _ Shared01.fact792 Shared02.fact467 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact979 : ¬(SecondCountableTopology (sp24)) :=
  propLogic65 _ _ _ Shared02.fact473 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact980 : BaireSpace (sp24) :=
  propLogic64 _ _ _ Shared01.fact892 Shared02.fact453 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact981 : T0Space (sp24) :=
  propLogic64 _ _ _ Shared01.fact770 Shared02.fact478 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact982 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic57 _ _ _ Shared01.fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact983 : ¬(T1Space (sp22)) :=
  propLogic55 _ _ _ Shared02.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact984 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic55 _ _ _ Shared02.fact169 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact985 : ¬(T2Space (sp22)) :=
  propLogic55 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact986 : TopologyByExample.DSpace (sp22) :=
  propLogic62 _ _ _ Shared02.fact158 Shared01.fact791 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact987 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic62 _ _ _ Shared02.fact195 fact449 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact988 : TopologyByExample.SoberSpace (sp22) :=
  propLogic62 _ _ _ Shared02.fact181 fact448 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact989 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic57 _ _ _ Shared01.fact774 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact990 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic62 _ _ _ Shared02.fact174 Shared01.fact796 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact991 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic57 _ _ _ Shared01.fact777 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact992 : TopologyByExample.CSpace (sp22) :=
  propLogic62 _ _ _ Shared02.fact142 Shared01.fact784 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact993 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic62 _ _ _ Shared02.fact155 Shared01.fact790 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact994 : CompactSpace (sp22) :=
  propLogic62 _ _ _ Shared02.fact146 Shared01.fact787 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact995 : LocallyCompactSpace (sp22) :=
  propLogic62 _ _ _ Shared02.fact170 Shared01.fact794 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact996 : ¬(PrespectralSpace (sp22)) :=
  propLogic57 _ _ _ Shared01.fact788 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact997 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic57 _ _ _ Shared01.fact785 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact998 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic55 _ _ _ Shared02.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact999 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic55 _ _ _ Shared02.fact202 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1000 : ¬(Finite (sp22)) :=
  propLogic55 _ _ _ Shared02.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1001 : ¬(Countable (sp22)) :=
  propLogic55 _ _ _ Shared02.fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1002 : FirstCountableTopology (sp22) :=
  propLogic62 _ _ _ Shared02.fact164 Shared01.fact793 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1003 : ¬(SecondCountableTopology (sp22)) :=
  propLogic55 _ _ _ Shared02.fact176 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1004 : BaireSpace (sp22) :=
  propLogic62 _ _ _ Shared02.fact139 Shared01.fact783 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1005 : T0Space (sp22) :=
  propLogic62 _ _ _ Shared02.fact188 Shared01.fact799 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1006 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic55 _ _ _ Shared01.fact933 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1007 : ¬(T1Space (sp10)) :=
  propLogic55 _ _ _ Shared01.fact936 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1008 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic55 _ _ _ Shared01.fact921 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1009 : ¬(T2Space (sp10)) :=
  propLogic55 _ _ _ Shared01.fact938 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1010 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic57 _ _ _ Shared03.fact1145 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1011 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic57 _ _ _ Shared03.fact1168 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1012 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic57 _ _ _ Shared03.fact1161 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1013 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic55 _ _ _ Shared01.fact887 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1014 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic62 _ _ _ Shared01.fact929 Shared03.fact1154 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1015 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic55 _ _ _ Shared01.fact888 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1016 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic57 _ _ _ Shared03.fact1132 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1017 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic62 _ _ _ Shared01.fact914 Shared03.fact1143 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1018 : ¬(CompactSpace (sp10)) :=
  propLogic55 _ _ _ Shared01.fact908 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1019 : LocallyCompactSpace (sp10) :=
  propLogic62 _ _ _ Shared01.fact922 Shared03.fact1152 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1020 : ¬(PrespectralSpace (sp10)) :=
  propLogic55 _ _ _ Shared01.fact909 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1021 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic62 _ _ _ Shared01.fact905 Shared03.fact1135 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1022 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic55 _ _ _ Shared01.fact924 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1023 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic55 _ _ _ Shared01.fact940 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1024 : ¬(Finite (sp10)) :=
  propLogic55 _ _ _ Shared01.fact917 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1025 : ¬(Countable (sp10)) :=
  propLogic55 _ _ _ Shared01.fact916 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1026 : FirstCountableTopology (sp65) :=
  propLogic62 _ _ _ Shared03.fact808 Shared01.fact792 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1027 : FirstCountableTopology (sp10) :=
  propLogic62 _ _ _ fact1026 Shared03.fact1149 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1028 : ¬(SecondCountableTopology (sp10)) :=
  propLogic55 _ _ _ Shared01.fact932 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1029 : BaireSpace (sp10) :=
  propLogic62 _ _ _ Shared01.fact893 Shared03.fact1131 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1030 : T0Space (sp10) :=
  propLogic62 _ _ _ Shared01.fact935 Shared03.fact1163 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1031 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact621 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1032 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic65 _ _ _ fact1031 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1033 : ¬(T1Space (sp53)) :=
  propLogic57 _ _ _ Shared03.fact1175 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1034 : ¬(T1Space (sp38)) :=
  propLogic65 _ _ _ fact1033 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact1174 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1036 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic65 _ _ _ fact1035 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1037 : ¬(T2Space (sp53)) :=
  propLogic57 _ _ _ Shared03.fact1176 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1038 : ¬(T2Space (sp38)) :=
  propLogic65 _ _ _ fact1037 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1039 : TopologyByExample.DSpace (sp53) :=
  propLogic62 _ _ _ Shared01.fact780 Shared03.fact1172 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1040 : TopologyByExample.DSpace (sp38) :=
  propLogic64 _ _ _ Shared03.fact804 fact1039 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1041 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic62 _ _ _ Shared01.fact782 Shared03.fact631 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1042 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic64 _ _ _ Shared03.fact783 fact1041 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1043 : TopologyByExample.SoberSpace (sp53) :=
  propLogic62 _ _ _ Shared01.fact781 Shared03.fact630 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1044 : TopologyByExample.SoberSpace (sp38) :=
  propLogic64 _ _ _ Shared03.fact820 fact1043 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic57 _ _ _ Shared03.fact622 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1046 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic65 _ _ _ fact1045 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1047 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic62 _ _ _ Shared01.fact928 Shared03.fact1120 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1048 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic64 _ _ _ Shared02.fact121 fact1047 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact625 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1050 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic65 _ _ _ fact1049 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1051 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact624 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1052 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic65 _ _ _ fact1051 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1053 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic62 _ _ _ Shared01.fact789 Shared03.fact639 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1054 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic64 _ _ _ Shared03.fact798 fact1053 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1055 : ¬(CompactSpace (sp38)) :=
  propLogic66 _ _ _ Shared03.fact791 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1056 : LocallyCompactSpace (sp53) :=
  propLogic62 _ _ _ Shared01.fact779 Shared03.fact629 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1057 : LocallyCompactSpace (sp38) :=
  propLogic64 _ _ _ Shared03.fact780 fact1056 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1058 : ¬(PrespectralSpace (sp53)) :=
  propLogic55 _ _ _ Shared01.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1059 : ¬(PrespectralSpace (sp38)) :=
  propLogic65 _ _ _ fact1058 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1060 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic62 _ _ _ Shared01.fact904 Shared03.fact1112 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1061 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic64 _ _ _ Shared02.fact107 fact1060 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1062 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic66 _ _ _ Shared03.fact813 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1063 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact1178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1064 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic65 _ _ _ fact1063 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1065 : ¬(Finite (sp38)) :=
  propLogic66 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1066 : ¬(Countable (sp38)) :=
  propLogic66 _ _ _ Shared03.fact800 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1067 : FirstCountableTopology (sp53) :=
  propLogic62 _ _ _ Shared01.fact792 Shared03.fact643 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1068 : FirstCountableTopology (sp38) :=
  propLogic64 _ _ _ Shared03.fact808 fact1067 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1069 : ¬(SecondCountableTopology (sp38)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1070 : BaireSpace (sp53) :=
  propLogic62 _ _ _ Shared01.fact892 Shared03.fact1129 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1071 : BaireSpace (sp38) :=
  propLogic64 _ _ _ Shared02.fact102 fact1070 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1072 : T0Space (sp53) :=
  propLogic62 _ _ _ Shared01.fact770 Shared03.fact620 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1073 : T0Space (sp38) :=
  propLogic64 _ _ _ Shared03.fact824 fact1072 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1074 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic55 _ _ _ Shared01.fact797 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1075 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic65 _ _ _ fact1074 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1076 : ¬(T1Space (sp55)) :=
  propLogic57 _ _ _ Shared03.fact1164 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1077 : ¬(T1Space (sp42)) :=
  propLogic65 _ _ _ fact1076 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1078 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact1150 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1079 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic65 _ _ _ fact1078 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1080 : ¬(T2Space (sp55)) :=
  propLogic57 _ _ _ Shared03.fact1166 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1081 : ¬(T2Space (sp42)) :=
  propLogic65 _ _ _ fact1080 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1082 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact1144 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1083 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic65 _ _ _ fact1082 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1084 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact1159 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1085 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic65 _ _ _ fact1084 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1086 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact1160 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1087 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic65 _ _ _ fact1086 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1088 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic55 _ _ _ Shared01.fact773 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1089 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic65 _ _ _ fact1088 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1090 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic62 _ _ _ Shared01.fact928 Shared03.fact1153 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1091 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic64 _ _ _ Shared02.fact121 fact1090 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1092 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic55 _ _ _ Shared01.fact776 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1093 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic65 _ _ _ fact1092 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1094 : TopologyByExample.CSpace (sp55) :=
  propLogic62 _ _ _ Shared01.fact778 Shared02.fact285 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1095 : TopologyByExample.CSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact786 fact1094 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1096 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic62 _ _ _ Shared01.fact789 Shared03.fact1142 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1097 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact798 fact1096 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1098 : ¬(CompactSpace (sp42)) :=
  propLogic66 _ _ _ Shared03.fact791 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1099 : LocallyCompactSpace (sp55) :=
  propLogic62 _ _ _ Shared01.fact779 Shared03.fact1141 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1100 : LocallyCompactSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact780 fact1099 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1101 : ¬(PrespectralSpace (sp55)) :=
  propLogic55 _ _ _ Shared01.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1102 : ¬(PrespectralSpace (sp42)) :=
  propLogic65 _ _ _ fact1101 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1103 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic62 _ _ _ Shared01.fact904 Shared03.fact1134 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1104 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic64 _ _ _ Shared02.fact107 fact1103 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1105 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic66 _ _ _ Shared03.fact813 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1106 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact1170 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1107 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic65 _ _ _ fact1106 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1108 : ¬(Finite (sp42)) :=
  propLogic66 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1109 : ¬(Countable (sp42)) :=
  propLogic66 _ _ _ Shared03.fact800 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1110 : FirstCountableTopology (sp55) :=
  propLogic62 _ _ _ Shared01.fact792 Shared03.fact1148 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1111 : FirstCountableTopology (sp42) :=
  propLogic64 _ _ _ Shared03.fact808 fact1110 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1112 : ¬(SecondCountableTopology (sp42)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1113 : BaireSpace (sp55) :=
  propLogic62 _ _ _ Shared01.fact892 Shared03.fact1130 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1114 : BaireSpace (sp42) :=
  propLogic64 _ _ _ Shared02.fact102 fact1113 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1115 : T0Space (sp55) :=
  propLogic62 _ _ _ Shared01.fact770 Shared03.fact1158 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1116 : T0Space (sp42) :=
  propLogic64 _ _ _ Shared03.fact824 fact1115 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1117 : TopologyByExample.DSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact804 Shared01.fact780 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1118 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact783 Shared01.fact782 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1119 : TopologyByExample.SoberSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact820 Shared01.fact781 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1120 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic57 _ _ _ fact1031 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1121 : ¬(T1Space (sp12)) :=
  propLogic55 _ _ _ Shared02.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1122 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact169 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1123 : ¬(T2Space (sp12)) :=
  propLogic55 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1124 : TopologyByExample.DSpace (sp12) :=
  propLogic62 _ _ _ Shared02.fact158 fact1039 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1125 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic62 _ _ _ Shared02.fact195 fact1041 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1126 : TopologyByExample.SoberSpace (sp12) :=
  propLogic62 _ _ _ Shared02.fact181 fact1043 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1127 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic57 _ _ _ fact1045 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1128 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic62 _ _ _ Shared02.fact174 fact1047 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1129 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic57 _ _ _ fact1049 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1130 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic57 _ _ _ fact1051 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1131 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic62 _ _ _ Shared02.fact155 fact1053 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1132 : CompactSpace (sp53) :=
  propLogic62 _ _ _ Shared01.fact786 Shared03.fact636 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1133 : CompactSpace (sp12) :=
  propLogic62 _ _ _ Shared02.fact146 fact1132 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1134 : LocallyCompactSpace (sp12) :=
  propLogic62 _ _ _ Shared02.fact170 fact1056 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1135 : ¬(PrespectralSpace (sp12)) :=
  propLogic57 _ _ _ fact1058 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1136 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic62 _ _ _ Shared02.fact143 fact1060 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1137 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1138 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact202 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1139 : ¬(Finite (sp12)) :=
  propLogic55 _ _ _ Shared02.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1140 : ¬(Countable (sp12)) :=
  propLogic55 _ _ _ Shared02.fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1141 : FirstCountableTopology (sp12) :=
  propLogic62 _ _ _ Shared02.fact164 fact1067 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1142 : ¬(SecondCountableTopology (sp12)) :=
  propLogic55 _ _ _ Shared02.fact176 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1143 : BaireSpace (sp12) :=
  propLogic62 _ _ _ Shared02.fact139 fact1070 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1144 : T0Space (sp12) :=
  propLogic62 _ _ _ Shared02.fact188 fact1072 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1145 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic55 _ _ _ Shared01.fact797 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1146 : ¬(T1Space (sp51)) :=
  propLogic57 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1147 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic57 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1148 : ¬(T2Space (sp51)) :=
  propLogic57 _ _ _ Shared03.fact610 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1149 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic57 _ _ _ Shared03.fact586 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1150 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic57 _ _ _ Shared03.fact597 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1151 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic57 _ _ _ Shared03.fact604 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1152 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic55 _ _ _ Shared01.fact773 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1153 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic57 _ _ _ Shared03.fact588 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1154 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic55 _ _ _ Shared01.fact776 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1155 : TopologyByExample.CSpace (sp51) :=
  propLogic62 _ _ _ Shared01.fact778 Shared03.fact567 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1156 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic62 _ _ _ Shared01.fact789 Shared03.fact580 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1157 : CompactSpace (sp51) :=
  propLogic62 _ _ _ Shared01.fact786 Shared03.fact573 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1158 : LocallyCompactSpace (sp51) :=
  propLogic62 _ _ _ Shared01.fact779 Shared03.fact579 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1159 : ¬(PrespectralSpace (sp51)) :=
  propLogic55 _ _ _ Shared01.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1160 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic62 _ _ _ Shared01.fact904 Shared02.fact71 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1161 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic55 _ _ _ Shared01.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1162 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic57 _ _ _ Shared03.fact618 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1163 : ¬(Finite (sp51)) :=
  propLogic57 _ _ _ Shared03.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1164 : ¬(Countable (sp51)) :=
  propLogic57 _ _ _ Shared03.fact584 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1165 : FirstCountableTopology (sp51) :=
  propLogic62 _ _ _ Shared01.fact792 Shared03.fact591 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1166 : ¬(SecondCountableTopology (sp51)) :=
  propLogic57 _ _ _ Shared03.fact602 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1167 : BaireSpace (sp51) :=
  propLogic62 _ _ _ Shared01.fact892 Shared03.fact560 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1168 : T0Space (sp51) :=
  propLogic62 _ _ _ Shared01.fact770 Shared03.fact596 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1169 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic41 _ _ _ Shared01.fact797 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1170 : ¬(T1Space (sp45)) :=
  propLogic44 _ _ _ Shared02.fact189 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1171 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic44 _ _ _ Shared02.fact169 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1172 : ¬(T2Space (sp45)) :=
  propLogic44 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1173 : TopologyByExample.DSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact158 Shared01.fact780 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1174 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact195 Shared01.fact782 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1175 : TopologyByExample.SoberSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact181 Shared01.fact781 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1176 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic41 _ _ _ Shared01.fact773 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1177 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact174 Shared01.fact928 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1178 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic41 _ _ _ Shared01.fact776 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1179 : TopologyByExample.CSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact142 Shared01.fact778 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1180 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact155 Shared01.fact789 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1181 : CompactSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact146 Shared01.fact786 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1182 : LocallyCompactSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact170 Shared01.fact779 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1183 : ¬(PrespectralSpace (sp45)) :=
  propLogic41 _ _ _ Shared01.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1184 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact143 Shared01.fact904 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1185 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic44 _ _ _ Shared02.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1186 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic44 _ _ _ Shared02.fact202 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1187 : ¬(Finite (sp45)) :=
  propLogic44 _ _ _ Shared02.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1188 : ¬(Countable (sp45)) :=
  propLogic44 _ _ _ Shared02.fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1189 : FirstCountableTopology (sp45) :=
  propLogic63 _ _ _ Shared02.fact164 Shared01.fact792 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1190 : ¬(SecondCountableTopology (sp45)) :=
  propLogic44 _ _ _ Shared02.fact176 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1191 : BaireSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact139 Shared01.fact892 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1192 : T0Space (sp45) :=
  propLogic63 _ _ _ Shared02.fact188 Shared01.fact770 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1193 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact796 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1194 : ¬(T1Space (sp0)) :=
  propLogic44 _ _ _ Shared00.fact803 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1195 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact784 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1196 : ¬(T2Space (sp0)) :=
  propLogic44 _ _ _ Shared00.fact808 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1197 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic41 _ _ _ fact803 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1198 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic41 _ _ _ fact805 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1199 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic41 _ _ _ fact807 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1200 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic44 _ _ _ Shared00.fact749 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1201 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic63 _ _ _ Shared00.fact792 fact810 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1202 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact752 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1203 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact757 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1204 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic63 _ _ _ Shared00.fact772 fact814 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1205 : ¬(CompactSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact761 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1206 : LocallyCompactSpace (sp0) :=
  propLogic63 _ _ _ Shared00.fact785 fact817 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1207 : ¬(PrespectralSpace (sp0)) :=
  propLogic41 _ _ _ fact819 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1208 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic41 _ _ _ fact821 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1209 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact787 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1210 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact809 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1211 : ¬(Finite (sp0)) :=
  propLogic44 _ _ _ Shared00.fact774 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1212 : ¬(Countable (sp33)) :=
  propLogic57 _ _ _ fact494 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1213 : ¬(Countable (sp0)) :=
  propLogic41 _ _ _ fact1212 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1214 : FirstCountableTopology (sp0) :=
  propLogic63 _ _ _ Shared00.fact778 fact827 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1215 : SecondCountableTopology (sp61) :=
  propLogic11 _ _ _ Shared02.fact989 Shared01.fact771 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1216 : SecondCountableTopology (sp33) :=
  propLogic62 _ _ _ Shared03.fact1156 fact1215 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1217 : SecondCountableTopology (sp0) :=
  propLogic63 _ _ _ Shared00.fact795 fact1216 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1218 : BaireSpace (sp0) :=
  propLogic63 _ _ _ Shared00.fact756 fact830 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1219 : T0Space (sp0) :=
  propLogic63 _ _ _ Shared00.fact798 fact832 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1220 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic57 _ _ _ fact834 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1221 : ¬(T1Space (sp8)) :=
  propLogic55 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1222 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic55 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1223 : ¬(T2Space (sp8)) :=
  propLogic55 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1224 : TopologyByExample.DSpace (sp8) :=
  propLogic62 _ _ _ Shared03.fact164 fact842 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1225 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic62 _ _ _ Shared03.fact184 fact844 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1226 : TopologyByExample.SoberSpace (sp8) :=
  propLogic62 _ _ _ Shared03.fact177 fact846 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1227 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic57 _ _ _ fact848 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1228 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic62 _ _ _ Shared03.fact175 fact850 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1229 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic57 _ _ _ fact852 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1230 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic57 _ _ _ fact854 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1231 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic62 _ _ _ Shared03.fact162 fact856 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1232 : ¬(CompactSpace (sp8)) :=
  propLogic55 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1233 : LocallyCompactSpace (sp8) :=
  propLogic62 _ _ _ Shared03.fact161 fact859 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1234 : ¬(PrespectralSpace (sp8)) :=
  propLogic57 _ _ _ fact861 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1235 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic57 _ _ _ fact863 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1237 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic55 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1238 : ¬(Finite (sp8)) :=
  propLogic55 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1239 : ¬(Countable (sp30)) :=
  propLogic65 _ _ _ fact494 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1240 : ¬(Countable (sp8)) :=
  propLogic57 _ _ _ fact1239 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1241 : FirstCountableTopology (sp8) :=
  propLogic62 _ _ _ Shared03.fact166 fact870 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1242 : SecondCountableTopology (sp30) :=
  propLogic64 _ _ _ Shared03.fact642 fact1215 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1243 : SecondCountableTopology (sp8) :=
  propLogic62 _ _ _ Shared03.fact176 fact1242 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1244 : BaireSpace (sp8) :=
  propLogic62 _ _ _ Shared03.fact152 fact873 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1245 : T0Space (sp8) :=
  propLogic62 _ _ _ Shared03.fact179 fact875 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1246 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic57 _ _ _ fact877 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1247 : ¬(T1Space (sp11)) :=
  propLogic55 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1248 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic55 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1249 : ¬(T2Space (sp11)) :=
  propLogic55 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1250 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic57 _ _ _ fact803 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1251 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic57 _ _ _ fact805 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1252 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic57 _ _ _ fact807 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic57 _ _ _ fact888 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1254 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic62 _ _ _ Shared03.fact175 fact810 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic57 _ _ _ fact891 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1256 : TopologyByExample.CSpace (sp11) :=
  propLogic62 _ _ _ Shared03.fact154 fact893 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1257 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic62 _ _ _ Shared03.fact162 fact814 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1258 : ¬(CompactSpace (sp11)) :=
  propLogic55 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1259 : LocallyCompactSpace (sp11) :=
  propLogic62 _ _ _ Shared03.fact161 fact817 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1260 : ¬(PrespectralSpace (sp11)) :=
  propLogic57 _ _ _ fact819 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1261 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic57 _ _ _ fact821 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1262 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1263 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic55 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1264 : ¬(Finite (sp11)) :=
  propLogic55 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1265 : ¬(Countable (sp11)) :=
  propLogic57 _ _ _ fact1212 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1266 : FirstCountableTopology (sp11) :=
  propLogic62 _ _ _ Shared03.fact166 fact827 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1267 : SecondCountableTopology (sp11) :=
  propLogic62 _ _ _ Shared03.fact176 fact1216 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1268 : BaireSpace (sp11) :=
  propLogic62 _ _ _ Shared03.fact152 fact830 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1269 : T0Space (sp11) :=
  propLogic62 _ _ _ Shared03.fact179 fact832 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1270 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic57 _ _ _ Shared01.fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1271 : ¬(T1Space (sp37)) :=
  propLogic55 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1272 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic55 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1273 : ¬(T2Space (sp37)) :=
  propLogic55 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1274 : TopologyByExample.DSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact164 Shared01.fact791 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1275 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact184 fact449 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1276 : TopologyByExample.SoberSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact177 fact448 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1277 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic57 _ _ _ Shared01.fact774 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1278 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact175 Shared01.fact796 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1279 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic57 _ _ _ Shared01.fact777 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1280 : TopologyByExample.CSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact154 Shared01.fact784 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1281 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact162 Shared01.fact790 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1282 : ¬(CompactSpace (sp37)) :=
  propLogic55 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1283 : LocallyCompactSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact161 Shared01.fact794 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1284 : ¬(PrespectralSpace (sp37)) :=
  propLogic57 _ _ _ Shared01.fact788 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1285 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic57 _ _ _ Shared01.fact785 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1286 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1287 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic55 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1288 : ¬(Finite (sp37)) :=
  propLogic55 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1289 : ¬(Countable (sp37)) :=
  propLogic57 _ _ _ fact494 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1290 : FirstCountableTopology (sp37) :=
  propLogic62 _ _ _ Shared03.fact166 Shared01.fact793 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1291 : SecondCountableTopology (sp37) :=
  propLogic62 _ _ _ Shared03.fact176 fact1215 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1292 : BaireSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact152 Shared01.fact783 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1293 : T0Space (sp37) :=
  propLogic62 _ _ _ Shared03.fact179 Shared01.fact799 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1294 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic65 _ _ _ fact877 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1295 : ¬(T1Space (sp7)) :=
  propLogic65 _ _ _ fact879 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1296 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic65 _ _ _ fact881 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1297 : ¬(T2Space (sp7)) :=
  propLogic65 _ _ _ fact883 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1298 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic65 _ _ _ fact803 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1299 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic65 _ _ _ fact805 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1300 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic65 _ _ _ fact807 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1301 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic65 _ _ _ fact888 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1302 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic64 _ _ _ Shared03.fact1120 fact810 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1303 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic65 _ _ _ fact891 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1304 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic66 _ _ _ Shared03.fact624 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1305 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic64 _ _ _ Shared03.fact639 fact814 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1306 : CompactSpace (sp33) :=
  propLogic62 _ _ _ Shared03.fact1136 Shared01.fact787 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1307 : CompactSpace (sp7) :=
  propLogic64 _ _ _ Shared03.fact636 fact1306 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1308 : LocallyCompactSpace (sp7) :=
  propLogic64 _ _ _ Shared03.fact629 fact817 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1309 : ¬(PrespectralSpace (sp7)) :=
  propLogic65 _ _ _ fact819 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1310 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic65 _ _ _ fact821 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1311 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic57 _ _ _ Shared01.fact795 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1312 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic65 _ _ _ fact1311 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1313 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic65 _ _ _ fact901 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1314 : ¬(Finite (sp33)) :=
  propLogic55 _ _ _ Shared03.fact1146 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1315 : ¬(Finite (sp7)) :=
  propLogic65 _ _ _ fact1314 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1316 : ¬(Countable (sp7)) :=
  propLogic65 _ _ _ fact1212 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1317 : FirstCountableTopology (sp7) :=
  propLogic64 _ _ _ Shared03.fact643 fact827 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1318 : SecondCountableTopology (sp7) :=
  propLogic64 _ _ _ Shared03.fact642 fact1216 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1319 : BaireSpace (sp7) :=
  propLogic64 _ _ _ Shared03.fact1129 fact830 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1320 : T0Space (sp7) :=
  propLogic64 _ _ _ Shared03.fact620 fact832 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1321 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic65 _ _ _ Shared01.fact795 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1322 : ¬(Finite (sp30)) :=
  propLogic65 _ _ _ fact502 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1323 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic41 _ _ _ Shared01.fact797 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1324 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic44 _ _ _ fact1323 («conditional_rule.sum-t-d» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1325 : ¬(T1Space (sp60)) :=
  propLogic44 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1326 : ¬(T1Space (sp6)) :=
  propLogic44 _ _ _ fact1325 («conditional_rule.sum-t1» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1327 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic44 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1328 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic44 _ _ _ fact1327 («conditional_rule.sum-kc-space» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1329 : ¬(T2Space (sp60)) :=
  propLogic44 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1330 : ¬(T2Space (sp6)) :=
  propLogic44 _ _ _ fact1329 («conditional_rule.sum-t2» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1331 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic41 _ _ _ Shared03.fact1145 («conditional_rule.sum-d-space» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1332 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic41 _ _ _ Shared03.fact1168 («conditional_rule.sum-well-filtered» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1333 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic41 _ _ _ Shared03.fact1161 («conditional_rule.sum-sober» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1334 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic41 _ _ _ Shared01.fact773 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1335 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic44 _ _ _ fact1334 («conditional_rule.sum-alexandrov» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1336 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic63 _ _ _ Shared03.fact175 Shared01.fact928 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1337 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic63 _ _ _ fact1336 Shared03.fact1154 («conditional_rule.sum-scott» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1338 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic41 _ _ _ Shared01.fact776 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1339 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic44 _ _ _ fact1338 («conditional_rule.sum-b-space» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1340 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic41 _ _ _ Shared03.fact1132 («conditional_rule.sum-c-space» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1341 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic63 _ _ _ Shared03.fact162 Shared01.fact789 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1342 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic63 _ _ _ fact1341 Shared03.fact1143 («conditional_rule.sum-core-compact» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1343 : ¬(CompactSpace (sp60)) :=
  propLogic44 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1344 : ¬(CompactSpace (sp6)) :=
  propLogic44 _ _ _ fact1343 («conditional_rule.sum-compact» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1345 : LocallyCompactSpace (sp60) :=
  propLogic63 _ _ _ Shared03.fact161 Shared01.fact779 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1346 : LocallyCompactSpace (sp6) :=
  propLogic63 _ _ _ fact1345 Shared03.fact1152 («conditional_rule.sum-locally-compact» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1347 : ¬(PrespectralSpace (sp60)) :=
  propLogic41 _ _ _ Shared01.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1348 : ¬(PrespectralSpace (sp6)) :=
  propLogic44 _ _ _ fact1347 («conditional_rule.sum-compact-open-basis» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1349 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic63 _ _ _ Shared03.fact155 Shared01.fact904 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1350 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic63 _ _ _ fact1349 Shared03.fact1135 («conditional_rule.sum-coherent» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1351 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic44 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic44 _ _ _ fact1351 («conditional_rule.sum-noetherian» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1353 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic44 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1354 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic44 _ _ _ fact1353 («conditional_rule.sum-zero-dimensional» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1355 : ¬(Finite (sp60)) :=
  propLogic44 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1356 : ¬(Finite (sp6)) :=
  propLogic44 _ _ _ fact1355 («conditional_rule.sum-finite» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1357 : ¬(Countable (sp60)) :=
  propLogic41 _ _ _ Shared01.fact772 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1358 : ¬(Countable (sp6)) :=
  propLogic44 _ _ _ fact1357 («conditional_rule.sum-countable» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1359 : FirstCountableTopology (sp60) :=
  propLogic63 _ _ _ Shared03.fact166 Shared01.fact792 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1360 : FirstCountableTopology (sp6) :=
  propLogic63 _ _ _ fact1359 Shared03.fact1149 («conditional_rule.sum-first-countable» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1361 : SecondCountableTopology (sp60) :=
  propLogic63 _ _ _ Shared03.fact176 Shared01.fact771 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1362 : SecondCountableTopology (sp6) :=
  propLogic63 _ _ _ fact1361 Shared03.fact1157 («conditional_rule.sum-second-countable» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1363 : BaireSpace (sp60) :=
  propLogic63 _ _ _ Shared03.fact152 Shared01.fact892 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1364 : BaireSpace (sp6) :=
  propLogic63 _ _ _ fact1363 Shared03.fact1131 («conditional_rule.sum-baire» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1365 : T0Space (sp60) :=
  propLogic63 _ _ _ Shared03.fact179 Shared01.fact770 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1366 : T0Space (sp6) :=
  propLogic63 _ _ _ fact1365 Shared03.fact1163 («conditional_rule.sum-t0» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1367 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic57 _ _ _ fact1031 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1368 : ¬(T1Space (sp29)) :=
  propLogic55 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic55 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1370 : ¬(T2Space (sp29)) :=
  propLogic55 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1371 : TopologyByExample.DSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact164 fact1039 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1372 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact184 fact1041 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1373 : TopologyByExample.SoberSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact177 fact1043 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1374 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic57 _ _ _ fact1045 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1375 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact175 fact1047 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1376 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic57 _ _ _ fact1049 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1377 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic57 _ _ _ fact1051 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1378 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact162 fact1053 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1379 : ¬(CompactSpace (sp29)) :=
  propLogic55 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1380 : LocallyCompactSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact161 fact1056 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1381 : ¬(PrespectralSpace (sp29)) :=
  propLogic57 _ _ _ fact1058 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1382 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact155 fact1060 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1383 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1384 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic55 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1385 : ¬(Finite (sp29)) :=
  propLogic55 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1386 : ¬(Countable (sp53)) :=
  propLogic55 _ _ _ Shared01.fact772 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1387 : ¬(Countable (sp29)) :=
  propLogic57 _ _ _ fact1386 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1388 : FirstCountableTopology (sp29) :=
  propLogic62 _ _ _ Shared03.fact166 fact1067 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1389 : SecondCountableTopology (sp53) :=
  propLogic62 _ _ _ Shared01.fact771 Shared03.fact642 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1390 : SecondCountableTopology (sp29) :=
  propLogic62 _ _ _ Shared03.fact176 fact1389 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1391 : BaireSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact152 fact1070 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1392 : T0Space (sp29) :=
  propLogic62 _ _ _ Shared03.fact179 fact1072 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1393 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic57 _ _ _ fact1074 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1394 : ¬(T1Space (sp32)) :=
  propLogic55 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1395 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1396 : ¬(T2Space (sp32)) :=
  propLogic55 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1397 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic57 _ _ _ fact1082 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1398 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic57 _ _ _ fact1084 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1399 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic57 _ _ _ fact1086 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1400 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic57 _ _ _ fact1088 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1401 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic62 _ _ _ Shared03.fact175 fact1090 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1402 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic57 _ _ _ fact1092 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1403 : TopologyByExample.CSpace (sp32) :=
  propLogic62 _ _ _ Shared03.fact154 fact1094 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1404 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic62 _ _ _ Shared03.fact162 fact1096 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1405 : ¬(CompactSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1406 : LocallyCompactSpace (sp32) :=
  propLogic62 _ _ _ Shared03.fact161 fact1099 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1407 : ¬(PrespectralSpace (sp32)) :=
  propLogic57 _ _ _ fact1101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1408 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic62 _ _ _ Shared03.fact155 fact1103 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1409 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1410 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1411 : ¬(Finite (sp32)) :=
  propLogic55 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1412 : ¬(Countable (sp55)) :=
  propLogic55 _ _ _ Shared01.fact772 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1413 : ¬(Countable (sp32)) :=
  propLogic57 _ _ _ fact1412 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1414 : FirstCountableTopology (sp32) :=
  propLogic62 _ _ _ Shared03.fact166 fact1110 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1415 : SecondCountableTopology (sp55) :=
  propLogic62 _ _ _ Shared01.fact771 Shared03.fact1156 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1416 : SecondCountableTopology (sp32) :=
  propLogic62 _ _ _ Shared03.fact176 fact1415 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1417 : BaireSpace (sp32) :=
  propLogic62 _ _ _ Shared03.fact152 fact1113 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1418 : T0Space (sp32) :=
  propLogic62 _ _ _ Shared03.fact179 fact1115 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1419 : TopologyByExample.DSpace (sp60) :=
  propLogic63 _ _ _ Shared03.fact164 Shared01.fact780 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1420 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic63 _ _ _ Shared03.fact184 Shared01.fact782 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1421 : TopologyByExample.SoberSpace (sp60) :=
  propLogic63 _ _ _ Shared03.fact177 Shared01.fact781 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1422 : TopologyByExample.CSpace (sp60) :=
  propLogic63 _ _ _ Shared03.fact154 Shared01.fact778 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1423 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1162 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1424 : ¬(T1Space (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1165 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1425 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1151 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1426 : ¬(T2Space (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1427 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1145 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1428 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1168 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1429 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1161 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1430 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1127 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1431 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic64 _ _ _ Shared01.fact928 Shared03.fact1154 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1432 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1128 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1433 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1132 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1434 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic64 _ _ _ Shared01.fact789 Shared03.fact1143 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1435 : CompactSpace (sp27) :=
  propLogic64 _ _ _ Shared01.fact786 Shared03.fact1137 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1436 : LocallyCompactSpace (sp27) :=
  propLogic64 _ _ _ Shared01.fact779 Shared03.fact1152 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1437 : ¬(PrespectralSpace (sp27)) :=
  propLogic66 _ _ _ Shared01.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1438 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic64 _ _ _ Shared01.fact904 Shared03.fact1135 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1439 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic66 _ _ _ Shared01.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1440 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1171 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1441 : ¬(Finite (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1147 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1442 : ¬(Countable (sp27)) :=
  propLogic66 _ _ _ Shared01.fact772 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1443 : FirstCountableTopology (sp27) :=
  propLogic64 _ _ _ Shared01.fact792 Shared03.fact1149 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1444 : SecondCountableTopology (sp27) :=
  propLogic64 _ _ _ Shared01.fact771 Shared03.fact1157 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1445 : BaireSpace (sp27) :=
  propLogic64 _ _ _ Shared01.fact892 Shared03.fact1131 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1446 : T0Space (sp27) :=
  propLogic64 _ _ _ Shared01.fact770 Shared03.fact1163 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1447 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic55 _ _ _ Shared01.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1448 : ¬(Finite (sp53)) :=
  propLogic57 _ _ _ Shared03.fact1173 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1449 : CompactSpace (sp55) :=
  propLogic62 _ _ _ Shared01.fact786 Shared03.fact1136 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1450 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic55 _ _ _ Shared01.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1451 : ¬(Finite (sp55)) :=
  propLogic57 _ _ _ Shared03.fact1146 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1452 : ¬(Finite TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ Shared01.fact772 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1453 : TopologyByExample.TDSpace (sp50) :=
  propLogic71 _ _ fact285 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1454 : ¬(T1Space (sp50)) :=
  have h2950 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2950
  have h2949 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2950
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2949
  have _h2948 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1455 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have h2955 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2955
  have h2954 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2955
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2954
  have _h2953 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1456 : ¬(T2Space (sp50)) :=
  have h2960 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2960
  have h2959 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2960
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2959
  have _h2958 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1457 : TopologyByExample.DSpace (sp50) :=
  propLogic71 _ _ fact289 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1458 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic76 _ _ fact290 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1459 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic76 _ _ fact291 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1460 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic93 _ _ fact292 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1461 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic94 _ _ _ fact293 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1462 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic76 _ _ fact294 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1463 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic76 _ _ fact295 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1464 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic76 _ _ fact297 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1465 : ¬(CompactSpace (sp50)) :=
  propLogic76 _ _ fact299 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1466 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic76 _ _ fact301 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1467 : ¬(PrespectralSpace (sp50)) :=
  propLogic76 _ _ fact303 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1468 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic76 _ _ fact304 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1469 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic76 _ _ fact306 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1470 : ¬(ZeroDimensionalSpace (sp50)) :=
  have h2991 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2991
  have h2990 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2991
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2990
  have _h2989 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1471 : ¬(Finite (sp50)) :=
  propLogic76 _ _ fact308 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1472 : Countable (sp50) :=
  propLogic71 _ _ fact309 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1473 : FirstCountableTopology (sp50) :=
  propLogic71 _ _ fact311 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1474 : SecondCountableTopology (sp50) :=
  propLogic71 _ _ fact313 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1475 : BaireSpace (sp50) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1476 : T0Space (sp50) :=
  propLogic71 _ _ fact315 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1477 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic76 _ _ fact321 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1478 : ¬(T1Space (sp4)) :=
  have h3009 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3009
  have _h3008 : Nonempty (sp18) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact1479 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have h3013 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3013
  have _h3012 : Nonempty (sp18) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact1480 : ¬(T2Space (sp4)) :=
  have h3017 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3017
  have _h3016 : Nonempty (sp18) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact1481 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic76 _ _ fact326 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1482 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic76 _ _ fact328 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1483 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic76 _ _ fact330 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1484 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic93 _ _ fact331 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1485 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic94 _ _ _ fact333 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1486 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic76 _ _ fact335 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1487 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic76 _ _ fact337 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1488 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic71 _ _ fact340 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1489 : ¬(CompactSpace (sp4)) :=
  propLogic76 _ _ fact342 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1490 : LocallyCompactSpace (sp4) :=
  propLogic71 _ _ fact345 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1491 : PrespectralSpace (sp4) :=
  propLogic71 _ _ fact348 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1492 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic76 _ _ fact350 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1493 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic76 _ _ fact352 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1494 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h3047 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3047
  have _h3046 : Nonempty (sp18) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact1495 : ¬(Finite (sp4)) :=
  propLogic76 _ _ fact354 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1496 : Countable (sp4) :=
  propLogic71 _ _ fact356 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1497 : FirstCountableTopology (sp4) :=
  propLogic71 _ _ fact358 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1498 : SecondCountableTopology (sp4) :=
  propLogic71 _ _ fact360 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1499 : BaireSpace (sp4) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1500 : T0Space (sp4) :=
  propLogic71 _ _ fact364 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1501 : TopologyByExample.TDSpace (sp25) :=
  propLogic71 _ _ fact365 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1502 : ¬(T1Space (sp25)) :=
  have h3065 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3065
  have _h3064 : Nonempty (sp44) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1503 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have h3069 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3069
  have _h3068 : Nonempty (sp44) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1504 : ¬(T2Space (sp25)) :=
  have h3073 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3073
  have _h3072 : Nonempty (sp44) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1505 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic76 _ _ fact325 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1506 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic76 _ _ fact327 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1507 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic76 _ _ fact329 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1508 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic93 _ _ fact369 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1509 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic94 _ _ _ fact332 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1510 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic76 _ _ fact334 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1511 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic76 _ _ fact336 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1512 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic71 _ _ fact339 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1513 : ¬(CompactSpace (sp25)) :=
  propLogic76 _ _ fact341 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1514 : LocallyCompactSpace (sp25) :=
  propLogic71 _ _ fact344 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1515 : PrespectralSpace (sp25) :=
  propLogic71 _ _ fact347 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1516 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic76 _ _ fact349 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic76 _ _ fact351 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp25)) :=
  have h3103 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3103
  have _h3102 : Nonempty (sp44) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1519 : ¬(Finite (sp25)) :=
  propLogic76 _ _ fact371 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1520 : Countable (sp25) :=
  propLogic71 _ _ fact355 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1521 : FirstCountableTopology (sp25) :=
  propLogic71 _ _ fact357 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1522 : SecondCountableTopology (sp25) :=
  propLogic71 _ _ fact359 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1523 : BaireSpace (sp25) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1524 : T0Space (sp25) :=
  propLogic71 _ _ fact363 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1525 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic76 _ _ fact372 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1526 : ¬(T1Space (sp21)) :=
  have h3121 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3121
  have _h3120 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1527 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have h3125 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3125
  have _h3124 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1528 : ¬(T2Space (sp21)) :=
  have h3129 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3129
  have _h3128 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1529 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic76 _ _ fact376 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1530 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic76 _ _ fact377 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1531 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic76 _ _ fact378 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1532 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic93 _ _ fact379 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1533 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic94 _ _ _ fact380 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1534 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic76 _ _ fact381 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1535 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic76 _ _ fact382 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1536 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic71 _ _ fact383 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1537 : CompactSpace (sp21) :=
  propLogic71 _ _ fact384 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1538 : LocallyCompactSpace (sp21) :=
  propLogic71 _ _ fact385 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1539 : PrespectralSpace (sp21) :=
  propLogic71 _ _ fact386 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1540 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic76 _ _ fact387 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1541 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic76 _ _ fact388 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1542 : ¬(ZeroDimensionalSpace (sp21)) :=
  have h3159 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3159
  have _h3158 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1543 : ¬(Finite (sp21)) :=
  propLogic76 _ _ fact390 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1544 : Countable (sp21) :=
  propLogic71 _ _ fact391 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1545 : FirstCountableTopology (sp21) :=
  propLogic71 _ _ fact392 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1546 : SecondCountableTopology (sp21) :=
  propLogic71 _ _ fact393 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1547 : BaireSpace (sp21) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1548 : T0Space (sp21) :=
  propLogic71 _ _ fact395 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1549 : TopologyByExample.TDSpace (sp48) :=
  propLogic71 _ _ Shared03.fact934 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1550 : ¬(T1Space (sp48)) :=
  have h3177 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h3177
  have h3178 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3178
  have _h3176 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1551 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have h3182 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h3182
  have h3183 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3183
  have _h3181 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1552 : ¬(T2Space (sp48)) :=
  have h3187 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h3187
  have h3188 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3188
  have _h3186 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1553 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic76 _ _ Shared03.fact924 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1554 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic76 _ _ Shared03.fact939 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1555 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic76 _ _ Shared03.fact933 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1556 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic93 _ _ fact261 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1557 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic94 _ _ _ Shared03.fact932 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1558 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic76 _ _ fact264 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1559 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic76 _ _ fact266 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1560 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic71 _ _ fact338 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1561 : CompactSpace (sp48) :=
  propLogic71 _ _ Shared03.fact919 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1562 : LocallyCompactSpace (sp48) :=
  propLogic71 _ _ fact343 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1563 : PrespectralSpace (sp48) :=
  propLogic71 _ _ fact346 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1564 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic76 _ _ Shared03.fact917 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1565 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic76 _ _ fact273 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1566 : ¬(ZeroDimensionalSpace (sp48)) :=
  have h3218 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h3218
  have h3219 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3219
  have _h3217 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1567 : ¬(Finite (sp48)) :=
  propLogic76 _ _ fact276 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1568 : Countable (sp48) :=
  propLogic71 _ _ Shared03.fact923 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1569 : FirstCountableTopology (sp48) :=
  propLogic71 _ _ fact279 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1570 : SecondCountableTopology (sp48) :=
  propLogic71 _ _ fact281 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1571 : BaireSpace (sp48) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1572 : T0Space (sp48) :=
  propLogic71 _ _ Shared03.fact936 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1573 : ¬(T1Space (sp62)) :=
  have _h3234 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3235 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic57 _ _ _ Shared01.fact606 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1574 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3238 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3239 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact729 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1575 : ¬(T2Space (sp62)) :=
  have _h3242 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3243 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic57 _ _ _ Shared01.fact743 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1576 : CompactSpace (sp62) :=
  propLogic25 _ _ _ Shared03.fact918 Shared03.fact574 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1577 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h3248 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3249 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ Shared00.fact997 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1578 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3252 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3253 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic57 _ _ _ Shared01.fact747 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1579 : ¬(Finite (sp62)) :=
  have _h3256 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3257 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic57 _ _ _ Shared01.fact725 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
-- 00000000100101000000000: sum(real-scott, sum(poset-two-zeros, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact10, fact11, fact14, fact20, fact21, fact23, fact24, fact26, fact27, fact28, fact29, fact30, fact33, fact36, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (10496 : Nat).testBit i.val) :=
  Core.mk_realises 10496 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact10) (dec_false fact11) (dec_false fact14) (dec_true fact20) (dec_false fact21) (dec_true fact23) (dec_false fact24) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact33) (dec_false fact36) (dec_false fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact40, realises32⟩
-- 00000000100111000000000: open-extension(sum(real-scott, sum(poset-two-zeros, two-omega-one-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) := ⟨fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) = (fun i ↦ (14592 : Nat).testBit i.val) :=
  Core.mk_realises 14592 (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_true fact53) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))), inferInstance, fact64, realises40⟩
-- 00000000100101100000000: sum(nat-upper-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact76, fact78, fact81, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact96, fact97, fact99, fact101, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (26880 : Nat).testBit i.val) :=
  Core.mk_realises 26880 (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact76) (dec_true fact78) (dec_false fact81) (dec_false fact83) (dec_true fact85) (dec_false fact87) (dec_true fact89) (dec_true fact91) (dec_false fact93) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact106, realises48⟩
-- 00000000100111100000000: sum(poset-two-zeros, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact108, fact109, fact110, fact111, fact113, fact115, fact117, fact119, fact121, fact123, fact125, fact127, fact130, fact132, fact134, fact135, fact136, fact137, fact138, fact141, fact143, fact145, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (30976 : Nat).testBit i.val) :=
  Core.mk_realises 30976 (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_true fact121) (dec_false fact123) (dec_false fact125) (dec_true fact127) (dec_true fact130) (dec_true fact132) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact141) (dec_false fact143) (dec_false fact145) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact149, realises56⟩
-- 00000000100101010000000: sum(real-scott, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (43264 : Nat).testBit i.val) :=
  Core.mk_realises 43264 (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact174, realises95⟩
-- 00000000100111010000000: open-extension(sum(real-scott, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (47360 : Nat).testBit i.val) :=
  Core.mk_realises 47360 (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_true fact187) (dec_true fact188) (dec_false fact189) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact198, realises103⟩
-- 00000000100101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact199, fact201, fact203, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact218, fact219, fact221, fact222, fact223, fact224, fact225, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (59648 : Nat).testBit i.val) :=
  Core.mk_realises 59648 (dec_false fact199) (dec_false fact201) (dec_false fact203) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_true fact215) (dec_true fact216) (dec_true fact218) (dec_false fact219) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59648 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact227, realises111⟩
-- 00000000100111110000000: sum(either-or, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (63744 : Nat).testBit i.val) :=
  Core.mk_realises 63744 (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_true fact240) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63744 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact251, realises119⟩
-- 00000000100111111000000: sum(nat-upper-alexandrov, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact107, fact200, fact202, fact204, fact112, fact114, fact116, fact118, fact120, fact122, fact124, fact126, fact129, fact131, fact133, fact217, fact252, fact220, fact253, fact140, fact142, fact144, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (129280 : Nat).testBit i.val) :=
  Core.mk_realises 129280 (dec_false fact107) (dec_false fact200) (dec_false fact202) (dec_false fact204) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_true fact120) (dec_false fact122) (dec_false fact124) (dec_true fact126) (dec_true fact129) (dec_true fact131) (dec_true fact133) (dec_true fact217) (dec_true fact252) (dec_false fact220) (dec_false fact253) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact148, realises127⟩
-- 10000000000000000001110: sum(rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness421 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact262, fact263, fact265, fact267, fact268, fact269, fact270, fact271, fact272, fact274, fact275, fact277, fact278, fact280, fact282, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises421 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  Core.mk_realises 3670017 (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact262) (dec_false fact263) (dec_false fact265) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact274) (dec_false fact275) (dec_false fact277) (dec_true fact278) (dec_true fact280) (dec_true fact282) (dec_false fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow421 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact284, realises421⟩
-- 11001000000000000001110: sum(cofinite-naturals, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness424 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact297, fact299, fact301, fact303, fact304, fact306, fact307, fact308, fact309, fact311, fact313, fact314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises424 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  Core.mk_realises 3670035 (dec_true fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact297) (dec_false fact299) (dec_false fact301) (dec_false fact303) (dec_false fact304) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_true fact311) (dec_true fact313) (dec_false fact314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow424 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact315, realises424⟩
-- 11001110000000000001110: product(two-limit-sequence, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness427 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) := ⟨Shared01.fact856, Shared01.fact859, Shared01.fact851, Shared01.fact861, Shared01.fact849, Shared01.fact862, Shared01.fact854, fact316, fact317, fact318, fact319, fact296, fact298, fact300, fact302, Shared01.fact845, fact305, Shared01.fact865, fact320, Shared01.fact846, fact310, fact312, Shared01.fact844⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises427 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (ℚ)) = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  Core.mk_realises 3670131 (dec_true Shared01.fact856) (dec_true Shared01.fact859) (dec_false Shared01.fact851) (dec_false Shared01.fact861) (dec_true Shared01.fact849) (dec_true Shared01.fact862) (dec_true Shared01.fact854) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact296) (dec_false fact298) (dec_false fact300) (dec_false fact302) (dec_false Shared01.fact845) (dec_false fact305) (dec_false Shared01.fact865) (dec_false fact320) (dec_true Shared01.fact846) (dec_true fact310) (dec_true fact312) (dec_false Shared01.fact844)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow427 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (ℚ)), inferInstance, Shared01.fact858, realises427⟩
-- 00000000000101100001110: sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness434 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact321, fact322, fact323, fact324, fact326, fact328, fact330, fact331, fact333, fact335, fact337, fact340, fact342, fact345, fact348, fact350, fact352, fact353, fact354, fact356, fact358, fact360, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises434 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  Core.mk_realises 3696640 (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact326) (dec_false fact328) (dec_false fact330) (dec_false fact331) (dec_false fact333) (dec_false fact335) (dec_false fact337) (dec_true fact340) (dec_false fact342) (dec_true fact345) (dec_true fact348) (dec_false fact350) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact356) (dec_true fact358) (dec_true fact360) (dec_false fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow434 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact364, realises434⟩
-- 10000000000101100001110: sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness435 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact365, fact366, fact367, fact368, fact325, fact327, fact329, fact369, fact332, fact334, fact336, fact339, fact341, fact344, fact347, fact349, fact351, fact370, fact371, fact355, fact357, fact359, fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises435 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  Core.mk_realises 3696641 (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact325) (dec_false fact327) (dec_false fact329) (dec_false fact369) (dec_false fact332) (dec_false fact334) (dec_false fact336) (dec_true fact339) (dec_false fact341) (dec_true fact344) (dec_true fact347) (dec_false fact349) (dec_false fact351) (dec_false fact370) (dec_false fact371) (dec_true fact355) (dec_true fact357) (dec_true fact359) (dec_false fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow435 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact363, realises435⟩
-- 00000000000111100001110: sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness444 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises444 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  Core.mk_realises 3700736 (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_true fact384) (dec_true fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_true fact392) (dec_true fact393) (dec_false fact394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow444 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact395, realises444⟩
-- 10000000000111100001110: product(two-limit-sequence, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness445 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact934, Shared03.fact937, Shared03.fact925, Shared03.fact938, Shared03.fact924, Shared03.fact939, Shared03.fact933, fact261, Shared03.fact932, fact264, fact266, fact338, Shared03.fact919, fact343, fact346, Shared03.fact917, fact273, Shared03.fact940, fact276, Shared03.fact923, fact279, fact281, Shared03.fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises445 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  Core.mk_realises 3700737 (dec_true Shared03.fact934) (dec_false Shared03.fact937) (dec_false Shared03.fact925) (dec_false Shared03.fact938) (dec_false Shared03.fact924) (dec_false Shared03.fact939) (dec_false Shared03.fact933) (dec_false fact261) (dec_false Shared03.fact932) (dec_false fact264) (dec_false fact266) (dec_true fact338) (dec_true Shared03.fact919) (dec_true fact343) (dec_true fact346) (dec_false Shared03.fact917) (dec_false fact273) (dec_false Shared03.fact940) (dec_false fact276) (dec_true Shared03.fact923) (dec_true fact279) (dec_true fact281) (dec_false Shared03.fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow445 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact936, realises445⟩
-- 00000000100101000000001: sum(sum(discrete-reals, nat-two-tops-alexandrov), sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness534 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact405, fact407, fact409, fact411, fact413, fact414, fact416, fact418, fact420, fact421, fact422, fact423, fact424, fact426, fact427, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises534 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  Core.mk_realises 4204800 (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact405) (dec_true fact407) (dec_false fact409) (dec_false fact411) (dec_true fact413) (dec_false fact414) (dec_true fact416) (dec_false fact418) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact426) (dec_false fact427) (dec_true fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow534 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact432, realises534⟩
-- 00001110100101000000001: sum(discrete-reals, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness535 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact433, fact436, fact439, fact442, fact445, fact451, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact466, fact467, fact468, fact469, fact470, fact471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises535 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  Core.mk_realises 4204912 (dec_false fact433) (dec_false fact436) (dec_false fact439) (dec_false fact442) (dec_true fact445) (dec_true fact451) (dec_true fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow535 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact472, realises535⟩
-- 00000000100111000000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness547 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact486, fact487, fact488, fact489, fact491, fact492, fact493, fact496, fact497, fact499, fact500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises547 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  Core.mk_realises 4208896 (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_true fact484) (dec_true fact486) (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact496) (dec_false fact497) (dec_false fact499) (dec_true fact500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow547 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact501, realises547⟩
-- 00001110100111000000001: sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness548 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact396, fact435, fact438, fact441, fact444, fact450, fact452, fact404, fact406, fact408, fact410, fact412, fact485, fact415, fact417, fact419, fact490, fact465, fact503, fact495, fact425, fact498, fact429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises548 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  Core.mk_realises 4209008 (dec_false fact396) (dec_false fact435) (dec_false fact438) (dec_false fact441) (dec_true fact444) (dec_true fact450) (dec_true fact452) (dec_false fact404) (dec_true fact406) (dec_false fact408) (dec_false fact410) (dec_true fact412) (dec_true fact485) (dec_true fact415) (dec_false fact417) (dec_false fact419) (dec_false fact490) (dec_false fact465) (dec_false fact503) (dec_false fact495) (dec_false fact425) (dec_false fact498) (dec_true fact429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow548 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact431, realises548⟩
-- 00000000100101100000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness560 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises560 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  Core.mk_realises 4221184 (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_true fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_true fact527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow560 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact528, realises560⟩
-- 00001110100101100000001: sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness561 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact66, fact529, fact530, fact531, fact532, fact533, fact534, fact75, fact77, fact80, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact535, fact536, fact98, fact100, fact102, fact526⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises561 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  Core.mk_realises 4221296 (dec_false fact66) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_true fact532) (dec_true fact533) (dec_true fact534) (dec_false fact75) (dec_true fact77) (dec_false fact80) (dec_false fact82) (dec_true fact84) (dec_false fact86) (dec_true fact88) (dec_true fact90) (dec_false fact92) (dec_false fact94) (dec_false fact535) (dec_false fact536) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_true fact526)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow561 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact105, realises561⟩
-- 00000000100111100000001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness573 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact538, fact539, fact540, fact541, fact543, fact545, fact547, fact549, fact551, fact553, fact555, fact557, fact559, fact561, fact563, fact564, fact565, fact566, fact567, fact569, fact571, fact573, fact575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises573 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  Core.mk_realises 4225280 (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact543) (dec_false fact545) (dec_false fact547) (dec_false fact549) (dec_true fact551) (dec_false fact553) (dec_false fact555) (dec_true fact557) (dec_true fact559) (dec_true fact561) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact569) (dec_false fact571) (dec_false fact573) (dec_true fact575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow573 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact577, realises573⟩
-- 00001110100111100000001: sum(poset-two-zeros, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness574 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact9, fact586, fact13, fact19, fact587, fact22, fact588, fact25, fact589, fact590, fact591, fact592, fact32, fact35, fact593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises574 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  Core.mk_realises 4225392 (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_true fact582) (dec_true fact583) (dec_true fact584) (dec_false fact585) (dec_true fact9) (dec_false fact586) (dec_false fact13) (dec_true fact19) (dec_true fact587) (dec_true fact22) (dec_true fact588) (dec_false fact25) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact32) (dec_false fact35) (dec_true fact593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow574 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact39, realises574⟩
-- 00000000100101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness617 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises617 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  Core.mk_realises 4237568 (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_true fact602) (dec_false fact603) (dec_false fact604) (dec_true fact605) (dec_false fact606) (dec_true fact607) (dec_false fact608) (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_true fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow617 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact618, realises617⟩
-- 00001110100101010000001: sum(discrete-reals, sum(unit-interval-scott, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness618 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact620, fact623, fact627, fact630, fact632, fact634, fact636, fact638, fact640, fact642, fact644, fact646, fact647, fact649, fact651, fact653, fact654, fact658, fact659, fact660, fact662, fact663, fact665⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises618 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  Core.mk_realises 4237680 (dec_false fact620) (dec_false fact623) (dec_false fact627) (dec_false fact630) (dec_true fact632) (dec_true fact634) (dec_true fact636) (dec_false fact638) (dec_true fact640) (dec_false fact642) (dec_false fact644) (dec_true fact646) (dec_false fact647) (dec_true fact649) (dec_false fact651) (dec_true fact653) (dec_false fact654) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact662) (dec_false fact663) (dec_true fact665)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow618 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact667, realises618⟩
-- 00000000100111010000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness630 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact668, fact670, fact672, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact689, fact691, fact692, fact693, fact694, fact695⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises630 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  Core.mk_realises 4241664 (dec_false fact668) (dec_false fact670) (dec_false fact672) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679) (dec_false fact680) (dec_false fact681) (dec_true fact682) (dec_true fact683) (dec_true fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_false fact689) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow630 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact696, realises630⟩
-- 00001110100111010000001: sum(unit-interval-scott, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness631 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact619, fact622, fact626, fact629, fact631, fact633, fact635, fact637, fact639, fact641, fact643, fact645, fact697, fact648, fact650, fact652, fact698, fact657, fact699, fact700, fact661, fact701, fact664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises631 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  Core.mk_realises 4241776 (dec_false fact619) (dec_false fact622) (dec_false fact626) (dec_false fact629) (dec_true fact631) (dec_true fact633) (dec_true fact635) (dec_false fact637) (dec_true fact639) (dec_false fact641) (dec_false fact643) (dec_true fact645) (dec_true fact697) (dec_true fact648) (dec_false fact650) (dec_true fact652) (dec_false fact698) (dec_false fact657) (dec_false fact699) (dec_false fact700) (dec_false fact661) (dec_false fact701) (dec_true fact664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow631 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact666, realises631⟩
-- 00000000100101110000001: sum(discrete-reals, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness642 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises642 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  Core.mk_realises 4253952 (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_true fact715) (dec_true fact716) (dec_true fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow642 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact725, realises642⟩
-- 00001110100101110000001: sum(discrete-reals, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness643 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises643 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  Core.mk_realises 4254064 (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_true fact730) (dec_true fact731) (dec_true fact732) (dec_false fact733) (dec_true fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_true fact739) (dec_true fact740) (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_true fact748)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow643 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact749, realises643⟩
-- 00000000100111110000001: sum(either-or, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness654 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises654 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  Core.mk_realises 4258048 (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_true fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow654 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact773, realises654⟩
-- 00001110100111110000001: sum(either-or, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness655 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises655 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  Core.mk_realises 4258160 (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778) (dec_true fact779) (dec_true fact780) (dec_false fact781) (dec_true fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_true fact786) (dec_true fact787) (dec_true fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow655 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact797, realises655⟩
-- 00000000100111111000001: sum(nat-two-tops-alexandrov, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness665 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact537, fact669, fact671, fact673, fact542, fact544, fact546, fact548, fact550, fact552, fact554, fact556, fact558, fact560, fact562, fact609, fact798, fact688, fact690, fact568, fact570, fact572, fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises665 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  Core.mk_realises 4323584 (dec_false fact537) (dec_false fact669) (dec_false fact671) (dec_false fact673) (dec_false fact542) (dec_false fact544) (dec_false fact546) (dec_false fact548) (dec_true fact550) (dec_false fact552) (dec_false fact554) (dec_true fact556) (dec_true fact558) (dec_true fact560) (dec_true fact562) (dec_true fact609) (dec_true fact798) (dec_false fact688) (dec_false fact690) (dec_false fact568) (dec_false fact570) (dec_false fact572) (dec_true fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow665 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact576, realises665⟩
-- 00001110100111111000001: two-omega-one-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness666 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace) := ⟨fact65, fact621, fact625, fact628, fact443, fact447, fact446, fact74, fact8, fact79, fact12, fact18, fact128, fact17, fact16, fact165, fact15, fact656, fact624, fact139, fact31, fact34, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises666 : Core.studyRow (TopologyByExample.TwoOmegaOneTopScottSpace) = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  Core.mk_realises 4323696 (dec_false fact65) (dec_false fact621) (dec_false fact625) (dec_false fact628) (dec_true fact443) (dec_true fact447) (dec_true fact446) (dec_false fact74) (dec_true fact8) (dec_false fact79) (dec_false fact12) (dec_true fact18) (dec_true fact128) (dec_true fact17) (dec_true fact16) (dec_true fact165) (dec_true fact15) (dec_false fact656) (dec_false fact624) (dec_false fact139) (dec_false fact31) (dec_false fact34) (dec_true fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow666 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoOmegaOneTopScottSpace), inferInstance, fact38, realises666⟩
-- 00000000100101000000101: sum(sum(discrete-reals, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness763 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact799, fact800, fact801, fact802, fact804, fact806, fact808, fact809, fact811, fact812, fact813, fact815, fact816, fact818, fact820, fact822, fact823, fact824, fact825, fact826, fact828, fact829, fact831⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises763 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  Core.mk_realises 5253376 (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact804) (dec_false fact806) (dec_false fact808) (dec_false fact809) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_true fact815) (dec_false fact816) (dec_true fact818) (dec_false fact820) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact828) (dec_false fact829) (dec_true fact831)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow763 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact833, realises763⟩
-- 00001110100101000000101: sum(discrete-reals, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness764 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact835, fact837, fact839, fact841, fact843, fact845, fact847, fact849, fact851, fact853, fact855, fact857, fact858, fact860, fact862, fact864, fact865, fact867, fact868, fact869, fact871, fact872, fact874⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises764 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  Core.mk_realises 5253488 (dec_false fact835) (dec_false fact837) (dec_false fact839) (dec_false fact841) (dec_true fact843) (dec_true fact845) (dec_true fact847) (dec_false fact849) (dec_true fact851) (dec_false fact853) (dec_false fact855) (dec_true fact857) (dec_false fact858) (dec_true fact860) (dec_false fact862) (dec_false fact864) (dec_false fact865) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact871) (dec_false fact872) (dec_true fact874)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow764 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact876, realises764⟩
-- 00000000101101000000101: sum(discrete-reals, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness766 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact878, fact880, fact882, fact884, fact885, fact886, fact887, fact889, fact890, fact892, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact902, fact903, fact904, fact905, fact906, fact907⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises766 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  Core.mk_realises 5254400 (dec_false fact878) (dec_false fact880) (dec_false fact882) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact889) (dec_true fact890) (dec_false fact892) (dec_true fact894) (dec_true fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905) (dec_false fact906) (dec_true fact907)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow766 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact908, realises766⟩
-- 00001110101101000000101: sum(discrete-reals, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness767 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises767 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  Core.mk_realises 5254512 (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact914) (dec_true fact915) (dec_false fact916) (dec_true fact917) (dec_false fact918) (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_false fact930) (dec_true fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow767 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact932, realises767⟩
-- 00001110100111000000101: sum(either-or, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness776 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises776 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  Core.mk_realises 5257584 (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_true fact938) (dec_true fact939) (dec_false fact940) (dec_true fact941) (dec_false fact942) (dec_false fact943) (dec_true fact944) (dec_true fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954) (dec_false fact955) (dec_true fact956)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow776 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact957, realises776⟩
-- 00000000001111000000101: sum(unit-interval-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness777 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises777 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  Core.mk_realises 5258240 (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow777 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact981, realises777⟩
-- 00001110101111000000101: sum(either-or, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness779 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises779 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  Core.mk_realises 5258608 (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_true fact986) (dec_true fact987) (dec_true fact988) (dec_false fact989) (dec_true fact990) (dec_false fact991) (dec_true fact992) (dec_true fact993) (dec_true fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_true fact1004)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow779 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1005, realises779⟩
-- 00000000100101010000101: sum(sum(discrete-reals, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness832 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1027, fact1028, fact1029⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises832 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  Core.mk_realises 5286144 (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_true fact1014) (dec_false fact1015) (dec_false fact1016) (dec_true fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1027) (dec_false fact1028) (dec_true fact1029)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow832 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1030, realises832⟩
-- 00001110100101010000101: sum(discrete-reals, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness833 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1032, fact1034, fact1036, fact1038, fact1040, fact1042, fact1044, fact1046, fact1048, fact1050, fact1052, fact1054, fact1055, fact1057, fact1059, fact1061, fact1062, fact1064, fact1065, fact1066, fact1068, fact1069, fact1071⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises833 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  Core.mk_realises 5286256 (dec_false fact1032) (dec_false fact1034) (dec_false fact1036) (dec_false fact1038) (dec_true fact1040) (dec_true fact1042) (dec_true fact1044) (dec_false fact1046) (dec_true fact1048) (dec_false fact1050) (dec_false fact1052) (dec_true fact1054) (dec_false fact1055) (dec_true fact1057) (dec_false fact1059) (dec_true fact1061) (dec_false fact1062) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1068) (dec_false fact1069) (dec_true fact1071)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow833 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1073, realises833⟩
-- 00000000101101010000101: sum(discrete-reals, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness835 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1075, fact1077, fact1079, fact1081, fact1083, fact1085, fact1087, fact1089, fact1091, fact1093, fact1095, fact1097, fact1098, fact1100, fact1102, fact1104, fact1105, fact1107, fact1108, fact1109, fact1111, fact1112, fact1114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises835 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  Core.mk_realises 5287168 (dec_false fact1075) (dec_false fact1077) (dec_false fact1079) (dec_false fact1081) (dec_false fact1083) (dec_false fact1085) (dec_false fact1087) (dec_false fact1089) (dec_true fact1091) (dec_false fact1093) (dec_true fact1095) (dec_true fact1097) (dec_false fact1098) (dec_true fact1100) (dec_false fact1102) (dec_true fact1104) (dec_false fact1105) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1111) (dec_false fact1112) (dec_true fact1114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow835 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1116, realises835⟩
-- 00001110101101010000101: sum(discrete-reals, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness836 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨Shared01.fact933, Shared01.fact936, Shared01.fact921, Shared01.fact938, fact1117, fact1118, fact1119, Shared01.fact887, Shared01.fact929, Shared01.fact888, Shared01.fact899, Shared01.fact914, Shared01.fact908, Shared01.fact922, Shared01.fact909, Shared01.fact905, Shared01.fact924, Shared01.fact940, Shared01.fact917, Shared01.fact916, fact1026, Shared01.fact932, Shared01.fact893⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises836 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  Core.mk_realises 5287280 (dec_false Shared01.fact933) (dec_false Shared01.fact936) (dec_false Shared01.fact921) (dec_false Shared01.fact938) (dec_true fact1117) (dec_true fact1118) (dec_true fact1119) (dec_false Shared01.fact887) (dec_true Shared01.fact929) (dec_false Shared01.fact888) (dec_true Shared01.fact899) (dec_true Shared01.fact914) (dec_false Shared01.fact908) (dec_true Shared01.fact922) (dec_false Shared01.fact909) (dec_true Shared01.fact905) (dec_false Shared01.fact924) (dec_false Shared01.fact940) (dec_false Shared01.fact917) (dec_false Shared01.fact916) (dec_true fact1026) (dec_false Shared01.fact932) (dec_true Shared01.fact893)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow836 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared01.fact935, realises836⟩
-- 00001110100111010000101: sum(either-or, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness845 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises845 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  Core.mk_realises 5290352 (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_true fact1125) (dec_true fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_true fact1133) (dec_true fact1134) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141) (dec_false fact1142) (dec_true fact1143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow845 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1144, realises845⟩
-- 00000000001111010000101: sum(unit-interval-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness846 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises846 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  Core.mk_realises 5291008 (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_true fact1155) (dec_true fact1156) (dec_true fact1157) (dec_true fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165) (dec_false fact1166) (dec_true fact1167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow846 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1168, realises846⟩
-- 00001110101111010000101: sum(either-or, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness848 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises848 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  Core.mk_realises 5291376 (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_true fact1174) (dec_true fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_true fact1179) (dec_true fact1180) (dec_true fact1181) (dec_true fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_false fact1190) (dec_true fact1191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow848 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, fact1192, realises848⟩
-- 00000000100101000000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness910 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1213, fact1214, fact1217, fact1218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises910 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  Core.mk_realises 7350528 (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1213) (dec_true fact1214) (dec_true fact1217) (dec_true fact1218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow910 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1219, realises910⟩
-- 00001110100101000000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness911 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1240, fact1241, fact1243, fact1244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises911 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  Core.mk_realises 7350640 (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_true fact1225) (dec_true fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1240) (dec_true fact1241) (dec_true fact1243) (dec_true fact1244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow911 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1245, realises911⟩
-- 00000000101101000000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness913 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises913 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  Core.mk_realises 7351552 (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_true fact1256) (dec_true fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_true fact1267) (dec_true fact1268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow913 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1269, realises913⟩
-- 00001110101101000000111: sum(khalimsky-line, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness914 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises914 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  Core.mk_realises 7351664 (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_true fact1275) (dec_true fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_false fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_true fact1291) (dec_true fact1292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow914 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1293, realises914⟩
-- 00000000100111000000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness922 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1307, fact1308, fact1309, fact1310, fact1312, fact1313, fact1315, fact1316, fact1317, fact1318, fact1319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises922 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  Core.mk_realises 7354624 (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_true fact1307) (dec_true fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1312) (dec_false fact1313) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow922 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1320, realises922⟩
-- 00001110100111000000111: sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness923 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact834, fact836, fact838, fact840, fact842, fact844, fact846, fact848, fact850, fact852, fact854, fact856, fact945, fact859, fact861, fact863, fact1321, fact866, fact1322, fact1239, fact870, fact1242, fact873⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises923 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  Core.mk_realises 7354736 (dec_false fact834) (dec_false fact836) (dec_false fact838) (dec_false fact840) (dec_true fact842) (dec_true fact844) (dec_true fact846) (dec_false fact848) (dec_true fact850) (dec_false fact852) (dec_false fact854) (dec_true fact856) (dec_true fact945) (dec_true fact859) (dec_false fact861) (dec_false fact863) (dec_false fact1321) (dec_false fact866) (dec_false fact1322) (dec_false fact1239) (dec_true fact870) (dec_true fact1242) (dec_true fact873)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow923 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact875, realises923⟩
-- 00000000101111000000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness925 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact877, fact879, fact881, fact883, fact803, fact805, fact807, fact888, fact810, fact891, fact893, fact814, fact1306, fact817, fact819, fact821, fact1311, fact901, fact1314, fact1212, fact827, fact1216, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises925 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  Core.mk_realises 7355648 (dec_false fact877) (dec_false fact879) (dec_false fact881) (dec_false fact883) (dec_false fact803) (dec_false fact805) (dec_false fact807) (dec_false fact888) (dec_true fact810) (dec_false fact891) (dec_true fact893) (dec_true fact814) (dec_true fact1306) (dec_true fact817) (dec_false fact819) (dec_false fact821) (dec_false fact1311) (dec_false fact901) (dec_false fact1314) (dec_false fact1212) (dec_true fact827) (dec_true fact1216) (dec_true fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow925 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact832, realises925⟩
-- 00001110101111000000111: product(poset-two-zeros, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness926 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) := ⟨Shared01.fact798, fact434, fact437, fact440, Shared01.fact791, fact449, fact448, Shared01.fact774, Shared01.fact796, Shared01.fact777, Shared01.fact784, Shared01.fact790, Shared01.fact787, Shared01.fact794, Shared01.fact788, Shared01.fact785, Shared01.fact795, fact464, fact502, fact494, Shared01.fact793, fact1215, Shared01.fact783⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises926 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  Core.mk_realises 7355760 (dec_false Shared01.fact798) (dec_false fact434) (dec_false fact437) (dec_false fact440) (dec_true Shared01.fact791) (dec_true fact449) (dec_true fact448) (dec_false Shared01.fact774) (dec_true Shared01.fact796) (dec_false Shared01.fact777) (dec_true Shared01.fact784) (dec_true Shared01.fact790) (dec_true Shared01.fact787) (dec_true Shared01.fact794) (dec_false Shared01.fact788) (dec_false Shared01.fact785) (dec_false Shared01.fact795) (dec_false fact464) (dec_false fact502) (dec_false fact494) (dec_true Shared01.fact793) (dec_true fact1215) (dec_true Shared01.fact783)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow926 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared01.fact799, realises926⟩
-- 00000000100101010000111: sum(sum(khalimsky-line, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness973 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1324, fact1326, fact1328, fact1330, fact1331, fact1332, fact1333, fact1335, fact1337, fact1339, fact1340, fact1342, fact1344, fact1346, fact1348, fact1350, fact1352, fact1354, fact1356, fact1358, fact1360, fact1362, fact1364⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises973 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  Core.mk_realises 7383296 (dec_false fact1324) (dec_false fact1326) (dec_false fact1328) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1335) (dec_true fact1337) (dec_false fact1339) (dec_false fact1340) (dec_true fact1342) (dec_false fact1344) (dec_true fact1346) (dec_false fact1348) (dec_true fact1350) (dec_false fact1352) (dec_false fact1354) (dec_false fact1356) (dec_false fact1358) (dec_true fact1360) (dec_true fact1362) (dec_true fact1364)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow973 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1366, realises973⟩
-- 00001110100101010000111: sum(khalimsky-line, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness974 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1387, fact1388, fact1390, fact1391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises974 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  Core.mk_realises 7383408 (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_true fact1372) (dec_true fact1373) (dec_false fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_false fact1379) (dec_true fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1387) (dec_true fact1388) (dec_true fact1390) (dec_true fact1391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow974 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1392, realises974⟩
-- 00000000101101010000111: sum(khalimsky-line, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness976 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1413, fact1414, fact1416, fact1417⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises976 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  Core.mk_realises 7384320 (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_false fact1402) (dec_true fact1403) (dec_true fact1404) (dec_false fact1405) (dec_true fact1406) (dec_false fact1407) (dec_true fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1413) (dec_true fact1414) (dec_true fact1416) (dec_true fact1417)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow976 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1418, realises976⟩
-- 00001110101101010000111: sum(khalimsky-line, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness977 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1323, fact1325, fact1327, fact1329, fact1419, fact1420, fact1421, fact1334, fact1336, fact1338, fact1422, fact1341, fact1343, fact1345, fact1347, fact1349, fact1351, fact1353, fact1355, fact1357, fact1359, fact1361, fact1363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises977 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  Core.mk_realises 7384432 (dec_false fact1323) (dec_false fact1325) (dec_false fact1327) (dec_false fact1329) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_false fact1334) (dec_true fact1336) (dec_false fact1338) (dec_true fact1422) (dec_true fact1341) (dec_false fact1343) (dec_true fact1345) (dec_false fact1347) (dec_true fact1349) (dec_false fact1351) (dec_false fact1353) (dec_false fact1355) (dec_false fact1357) (dec_true fact1359) (dec_true fact1361) (dec_true fact1363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow977 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, fact1365, realises977⟩
-- 00000000100111010000111: sum(unit-interval-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness985 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises985 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  Core.mk_realises 7387392 (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_true fact1435) (dec_true fact1436) (dec_false fact1437) (dec_true fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_true fact1444) (dec_true fact1445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow985 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1446, realises985⟩
-- 00001110100111010000111: sum(unit-interval-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness986 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1031, fact1033, fact1035, fact1037, fact1039, fact1041, fact1043, fact1045, fact1047, fact1049, fact1051, fact1053, fact1132, fact1056, fact1058, fact1060, fact1447, fact1063, fact1448, fact1386, fact1067, fact1389, fact1070⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises986 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  Core.mk_realises 7387504 (dec_false fact1031) (dec_false fact1033) (dec_false fact1035) (dec_false fact1037) (dec_true fact1039) (dec_true fact1041) (dec_true fact1043) (dec_false fact1045) (dec_true fact1047) (dec_false fact1049) (dec_false fact1051) (dec_true fact1053) (dec_true fact1132) (dec_true fact1056) (dec_false fact1058) (dec_true fact1060) (dec_false fact1447) (dec_false fact1063) (dec_false fact1448) (dec_false fact1386) (dec_true fact1067) (dec_true fact1389) (dec_true fact1070)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow986 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1072, realises986⟩
-- 00000000101111010000111: sum(unit-interval-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness988 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1074, fact1076, fact1078, fact1080, fact1082, fact1084, fact1086, fact1088, fact1090, fact1092, fact1094, fact1096, fact1449, fact1099, fact1101, fact1103, fact1450, fact1106, fact1451, fact1412, fact1110, fact1415, fact1113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises988 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  Core.mk_realises 7388416 (dec_false fact1074) (dec_false fact1076) (dec_false fact1078) (dec_false fact1080) (dec_false fact1082) (dec_false fact1084) (dec_false fact1086) (dec_false fact1088) (dec_true fact1090) (dec_false fact1092) (dec_true fact1094) (dec_true fact1096) (dec_true fact1449) (dec_true fact1099) (dec_false fact1101) (dec_true fact1103) (dec_false fact1450) (dec_false fact1106) (dec_false fact1451) (dec_false fact1412) (dec_true fact1110) (dec_true fact1415) (dec_true fact1113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow988 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1115, realises988⟩
-- 00001110101111010000111: unit-interval-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness989 : (¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T1Space TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T2Space TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (CompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Finite TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Countable TopologyByExample.UnitIntervalScottSpace)) ∧ (FirstCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (SecondCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (BaireSpace TopologyByExample.UnitIntervalScottSpace) := ⟨Shared01.fact797, Shared01.fact918, Shared01.fact920, Shared01.fact937, Shared01.fact780, Shared01.fact782, Shared01.fact781, Shared01.fact773, Shared01.fact928, Shared01.fact776, Shared01.fact778, Shared01.fact789, Shared01.fact786, Shared01.fact779, Shared01.fact775, Shared01.fact904, Shared01.fact1071, Shared01.fact939, fact1452, Shared01.fact772, Shared01.fact792, Shared01.fact771, Shared01.fact892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises989 : Core.studyRow (TopologyByExample.UnitIntervalScottSpace) = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  Core.mk_realises 7388528 (dec_false Shared01.fact797) (dec_false Shared01.fact918) (dec_false Shared01.fact920) (dec_false Shared01.fact937) (dec_true Shared01.fact780) (dec_true Shared01.fact782) (dec_true Shared01.fact781) (dec_false Shared01.fact773) (dec_true Shared01.fact928) (dec_false Shared01.fact776) (dec_true Shared01.fact778) (dec_true Shared01.fact789) (dec_true Shared01.fact786) (dec_true Shared01.fact779) (dec_false Shared01.fact775) (dec_true Shared01.fact904) (dec_false Shared01.fact1071) (dec_false Shared01.fact939) (dec_false fact1452) (dec_false Shared01.fact772) (dec_true Shared01.fact792) (dec_true Shared01.fact771) (dec_true Shared01.fact892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow989 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UnitIntervalScottSpace), inferInstance, Shared01.fact770, realises989⟩
-- 10001000000000000001111: closed-extension(sum(cofinite-naturals, product(two-limit-sequence, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1018 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1018 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  Core.mk_realises 7864337 (dec_true fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1018 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))), inferInstance, fact1476, realises1018⟩
-- 00000000000101100001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1028 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1028 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  Core.mk_realises 7890944 (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_true fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1028 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1500, realises1028⟩
-- 10000000000101100001111: closed-extension(sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1029 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1029 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  Core.mk_realises 7890945 (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1029 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1524, realises1029⟩
-- 00000000000111100001111: closed-extension(sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1043 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1043 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  Core.mk_realises 7895040 (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1043 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1548, realises1043⟩
-- 10000000000111100001111: closed-extension(product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1044 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1044 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  Core.mk_realises 7895041 (dec_true fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1044 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1572, realises1044⟩
-- 00001110000111100001111: product(two-limit-sequence, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1047 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared02.fact837, fact1573, fact1574, fact1575, Shared02.fact826, Shared02.fact840, Shared02.fact836, Shared02.fact799, Shared02.fact833, Shared02.fact807, Shared02.fact814, Shared02.fact821, fact1576, Shared02.fact831, Shared02.fact818, Shared02.fact816, fact1577, fact1578, fact1579, Shared02.fact824, Shared02.fact830, Shared02.fact834, Shared02.fact813⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1047 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  Core.mk_realises 7895152 (dec_false Shared02.fact837) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true Shared02.fact826) (dec_true Shared02.fact840) (dec_true Shared02.fact836) (dec_false Shared02.fact799) (dec_false Shared02.fact833) (dec_false Shared02.fact807) (dec_false Shared02.fact814) (dec_true Shared02.fact821) (dec_true fact1576) (dec_true Shared02.fact831) (dec_true Shared02.fact818) (dec_false Shared02.fact816) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true Shared02.fact824) (dec_true Shared02.fact830) (dec_true Shared02.fact834) (dec_true Shared02.fact813)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1047 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared02.fact839, realises1047⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
