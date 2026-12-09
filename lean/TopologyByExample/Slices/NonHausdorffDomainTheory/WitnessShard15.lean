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
  propLogic57 _ _ _ Shared03.fact226 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact1 : ¬(T1Space (sp34)) :=
  propLogic57 _ _ _ Shared03.fact227 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact222 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact3 : ¬(T2Space (sp34)) :=
  propLogic57 _ _ _ Shared03.fact228 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact218 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact221 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact225 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic57 _ _ _ Shared03.fact209 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact8 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
private theorem fact9 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic58 _ _ _ Shared02.fact226 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact10 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic55 _ _ _ Shared03.fact224 fact9 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact211 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact12 : ¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_cSpace
private theorem fact13 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic51 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic56 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact15 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
private theorem fact16 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact17 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact18 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact19 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic58 _ _ _ Shared02.fact215 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact20 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic55 _ _ _ Shared03.fact217 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact21 : ¬(CompactSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact215 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact22 : LocallyCompactSpace (sp58) :=
  propLogic58 _ _ _ Shared02.fact214 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact23 : LocallyCompactSpace (sp34) :=
  propLogic55 _ _ _ Shared03.fact216 fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact24 : ¬(PrespectralSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact210 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact25 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact210 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact26 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic56 _ _ _ fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact27 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact28 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact229 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact29 : ¬(Finite (sp34)) :=
  propLogic57 _ _ _ Shared03.fact219 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact30 : ¬(Countable (sp34)) :=
  propLogic57 _ _ _ Shared03.fact208 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact31 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
private theorem fact32 : ¬(FirstCountableTopology (sp58)) :=
  propLogic51 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact33 : ¬(FirstCountableTopology (sp34)) :=
  propLogic56 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact34 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact35 : ¬(SecondCountableTopology (sp58)) :=
  propLogic51 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact36 : ¬(SecondCountableTopology (sp34)) :=
  propLogic56 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact37 : ¬(BaireSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact212 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact38 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
private theorem fact39 : T0Space (sp58) :=
  propLogic58 _ _ _ Shared02.fact229 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact40 : T0Space (sp34) :=
  propLogic55 _ _ _ Shared03.fact206 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact41 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic40 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp34)))
private theorem fact42 : ¬(T1Space (sp17)) :=
  have h77 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h77
  have _h76 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact43 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have h81 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h81
  have _h80 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact44 : ¬(T2Space (sp17)) :=
  have h85 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h85
  have _h84 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact45 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic40 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact46 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic40 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact47 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic40 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact48 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic40 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact49 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic37 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact50 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic40 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact51 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic40 _ _ fact14 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact52 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic37 _ _ fact20 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact53 : CompactSpace (sp17) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact54 : LocallyCompactSpace (sp17) :=
  propLogic37 _ _ fact23 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact55 : ¬(PrespectralSpace (sp17)) :=
  propLogic40 _ _ fact24 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact56 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic40 _ _ fact26 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact57 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic40 _ _ fact27 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp17)) :=
  have h115 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h115
  have _h114 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact59 : ¬(Finite (sp17)) :=
  propLogic40 _ _ fact29 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact60 : ¬(Countable (sp17)) :=
  propLogic40 _ _ fact30 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact61 : ¬(FirstCountableTopology (sp17)) :=
  propLogic40 _ _ fact33 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact62 : ¬(SecondCountableTopology (sp17)) :=
  propLogic40 _ _ fact36 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact63 : ¬(BaireSpace (sp17)) :=
  propLogic40 _ _ fact37 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact64 : T0Space (sp17) :=
  propLogic37 _ _ fact40 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact65 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_tdSpace
private theorem fact66 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic57 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic41 _ _ _ fact66 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact68 : ¬(T1Space (sp23)) :=
  propLogic43 _ _ _ Shared03.fact179 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact69 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic43 _ _ _ Shared03.fact172 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact70 : ¬(T2Space (sp23)) :=
  propLogic43 _ _ _ Shared03.fact180 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact71 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic43 _ _ _ Shared03.fact169 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact72 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic43 _ _ _ Shared03.fact176 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact73 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic43 _ _ _ Shared03.fact177 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact74 : ¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact75 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic57 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic41 _ _ _ fact75 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact77 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ Shared02.fact209 Shared01.fact109 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact78 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ Shared02.fact217 Shared01.fact123 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact79 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic16 _ _ _ fact77 fact78 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic55 _ _ _ fact8 fact79 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic54 _ _ _ Shared03.fact173 fact80 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact82 : ¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact83 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic57 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact84 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic41 _ _ _ fact83 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact85 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic57 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact86 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic41 _ _ _ fact85 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact87 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ Shared02.fact215 Shared01.fact120 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact88 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic55 _ _ _ fact18 fact87 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact89 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic54 _ _ _ Shared03.fact167 fact88 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact90 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h180 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h182 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h182
  have h183 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h182
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h183
  have _h181 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h182
    let h_infinite := h183
    exact (inferInstance))
  propLogic51 _ _ _ Shared01.fact115 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact91 : ¬(CompactSpace (sp46)) :=
  propLogic56 _ _ _ fact90 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact92 : ¬(CompactSpace (sp23)) :=
  propLogic41 _ _ _ fact91 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact93 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ Shared02.fact214 Shared01.fact119 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact94 : LocallyCompactSpace (sp46) :=
  propLogic55 _ _ _ fact17 fact93 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact95 : LocallyCompactSpace (sp23) :=
  propLogic54 _ _ _ Shared03.fact166 fact94 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact96 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ Shared02.fact212 Shared01.fact116 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact97 : PrespectralSpace (sp46) :=
  propLogic55 _ _ _ fact16 fact96 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact98 : PrespectralSpace (sp23) :=
  propLogic54 _ _ _ Shared03.fact165 fact97 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact99 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h202 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h204 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h204
  have h205 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h204
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h205
  have _h203 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h204
    let h_infinite := h205
    exact (inferInstance))
  propLogic61 _ _ _ _ _ Shared02.fact210 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact100 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic56 _ _ _ fact99 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic41 _ _ _ fact100 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h212 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h214 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h214
  have h215 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h214
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h215
  have _h213 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h214
    let h_infinite := h215
    exact (inferInstance))
  propLogic51 _ _ _ Shared01.fact125 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact103 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic56 _ _ _ fact102 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact104 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic41 _ _ _ fact103 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact105 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic43 _ _ _ Shared03.fact182 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact106 : ¬(Finite (sp23)) :=
  propLogic43 _ _ _ Shared03.fact170 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact107 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h226 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h228 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h228
  have h229 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h228
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h229
  have _h227 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h228
    let h_infinite := h229
    exact (inferInstance))
  propLogic51 _ _ _ Shared01.fact121 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact108 : ¬(Countable (sp46)) :=
  propLogic56 _ _ _ fact107 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact109 : ¬(Countable (sp23)) :=
  propLogic41 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact110 : ¬(FirstCountableTopology (sp46)) :=
  propLogic57 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact111 : ¬(FirstCountableTopology (sp23)) :=
  propLogic41 _ _ _ fact110 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact112 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h240 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic45 _ _ Shared01.fact128 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact113 : ¬(SecondCountableTopology (sp46)) :=
  propLogic56 _ _ _ fact112 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact114 : ¬(SecondCountableTopology (sp23)) :=
  propLogic41 _ _ _ fact113 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact115 : ¬(BaireSpace (sp23)) :=
  propLogic43 _ _ _ Shared03.fact160 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact116 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ Shared02.fact229 Shared01.fact130 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact117 : T0Space (sp46) :=
  propLogic55 _ _ _ fact38 fact116 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact118 : T0Space (sp23) :=
  propLogic54 _ _ _ Shared03.fact175 fact117 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact119 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic51 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact120 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic56 _ _ _ fact119 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact121 : ¬(T1Space (sp35)) :=
  propLogic57 _ _ _ Shared02.fact231 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact122 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic57 _ _ _ Shared02.fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact123 : ¬(T2Space (sp35)) :=
  propLogic57 _ _ _ Shared02.fact232 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact124 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact169 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact125 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic56 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact126 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact176 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact127 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic56 _ _ _ fact126 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact177 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact129 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic56 _ _ _ fact128 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact130 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic51 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact131 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic56 _ _ _ fact130 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact132 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact173 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact133 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic55 _ _ _ Shared02.fact226 fact132 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact134 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic51 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact135 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic56 _ _ _ fact134 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact136 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic51 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact137 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic56 _ _ _ fact136 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact138 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact167 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact139 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic55 _ _ _ Shared02.fact215 fact138 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact140 : CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact141 : CompactSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact164 fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact142 : CompactSpace (sp35) :=
  propLogic55 _ _ _ Shared02.fact211 fact141 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact143 : LocallyCompactSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact166 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact144 : LocallyCompactSpace (sp35) :=
  propLogic55 _ _ _ Shared02.fact214 fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact145 : PrespectralSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact165 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact146 : PrespectralSpace (sp35) :=
  propLogic55 _ _ _ Shared02.fact212 fact145 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact147 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic57 _ _ _ Shared02.fact210 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact148 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic57 _ _ _ Shared02.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact149 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic57 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact150 : ¬(Finite (sp35)) :=
  propLogic57 _ _ _ Shared02.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact151 : ¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_countable
private theorem fact152 : ¬(Countable (sp57)) :=
  propLogic51 _ _ _ fact151 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact153 : ¬(Countable (sp35)) :=
  propLogic56 _ _ _ fact152 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact154 : ¬(FirstCountableTopology (sp57)) :=
  propLogic51 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact155 : ¬(FirstCountableTopology (sp35)) :=
  propLogic56 _ _ _ fact154 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact156 : ¬(SecondCountableTopology (sp57)) :=
  propLogic51 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact157 : ¬(SecondCountableTopology (sp35)) :=
  propLogic56 _ _ _ fact156 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact158 : ¬(BaireSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact160 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact159 : ¬(BaireSpace (sp35)) :=
  propLogic56 _ _ _ fact158 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact160 : T0Space (sp57) :=
  propLogic58 _ _ _ Shared03.fact175 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact161 : T0Space (sp35) :=
  propLogic55 _ _ _ Shared02.fact229 fact160 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact162 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact226 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact163 : ¬(T1Space (sp56)) :=
  propLogic49 _ _ _ Shared03.fact227 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact164 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact222 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact165 : ¬(T2Space (sp56)) :=
  propLogic49 _ _ _ Shared03.fact228 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact166 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact218 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact167 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact221 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact168 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact225 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact169 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic49 _ _ _ Shared03.fact209 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact170 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact224 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact171 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact211 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact172 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic51 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact173 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact217 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact174 : ¬(CompactSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact215 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact175 : LocallyCompactSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact216 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact176 : ¬(PrespectralSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact210 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact177 : TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact178 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact214 fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact179 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact229 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact181 : ¬(Finite (sp56)) :=
  propLogic49 _ _ _ Shared03.fact219 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact182 : ¬(Countable (sp56)) :=
  propLogic49 _ _ _ Shared03.fact208 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact183 : ¬(FirstCountableTopology (sp56)) :=
  propLogic51 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact184 : ¬(SecondCountableTopology (sp56)) :=
  propLogic51 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact185 : ¬(BaireSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact212 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact186 : T0Space (sp56) :=
  propLogic58 _ _ _ Shared03.fact206 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact187 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic40 _ _ fact162 («conditional_rule.open-extension-t-d» (X := (sp56)))
private theorem fact188 : ¬(T1Space (sp40)) :=
  have h390 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h390
  have _h389 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact189 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have h394 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h394
  have _h393 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact190 : ¬(T2Space (sp40)) :=
  have h398 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h398
  have _h397 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact191 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic40 _ _ fact166 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact192 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic40 _ _ fact167 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact193 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic40 _ _ fact168 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact194 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic40 _ _ fact169 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact195 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic37 _ _ fact170 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact196 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic40 _ _ fact171 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact197 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic40 _ _ fact172 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact198 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic37 _ _ fact173 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact199 : CompactSpace (sp40) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact200 : LocallyCompactSpace (sp40) :=
  propLogic37 _ _ fact175 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact201 : ¬(PrespectralSpace (sp40)) :=
  propLogic40 _ _ fact176 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact202 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic37 _ _ fact178 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact203 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic40 _ _ fact179 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact204 : ¬(ZeroDimensionalSpace (sp40)) :=
  have h428 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h428
  have _h427 : Nonempty (sp56) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact205 : ¬(Finite (sp40)) :=
  propLogic40 _ _ fact181 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact206 : ¬(Countable (sp40)) :=
  propLogic40 _ _ fact182 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact207 : ¬(FirstCountableTopology (sp40)) :=
  propLogic40 _ _ fact183 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact208 : ¬(SecondCountableTopology (sp40)) :=
  propLogic40 _ _ fact184 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact209 : ¬(BaireSpace (sp40)) :=
  propLogic40 _ _ fact185 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact210 : T0Space (sp40) :=
  propLogic37 _ _ fact186 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact211 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic56 _ _ _ fact119 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact212 : ¬(T1Space (sp57)) :=
  propLogic49 _ _ _ Shared03.fact179 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact213 : ¬(T1Space (sp47)) :=
  propLogic56 _ _ _ fact212 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact214 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact172 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact215 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic56 _ _ _ fact214 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact216 : ¬(T2Space (sp57)) :=
  propLogic49 _ _ _ Shared03.fact180 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact217 : ¬(T2Space (sp47)) :=
  propLogic56 _ _ _ fact216 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact218 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic56 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact219 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic56 _ _ _ fact126 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact220 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic56 _ _ _ fact128 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact221 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic56 _ _ _ fact130 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact222 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic55 _ _ _ Shared01.fact127 fact132 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact223 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic56 _ _ _ fact134 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact224 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic56 _ _ _ fact136 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact225 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic55 _ _ _ Shared01.fact120 fact138 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact226 : ¬(CompactSpace (sp47)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact227 : LocallyCompactSpace (sp47) :=
  propLogic55 _ _ _ Shared01.fact119 fact143 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact228 : PrespectralSpace (sp47) :=
  propLogic55 _ _ _ Shared01.fact116 fact145 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact229 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact163 fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact230 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic55 _ _ _ Shared01.fact113 fact229 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact231 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact232 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact182 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact233 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic56 _ _ _ fact232 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact234 : ¬(Finite (sp47)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact235 : ¬(Countable (sp47)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact236 : ¬(FirstCountableTopology (sp47)) :=
  propLogic56 _ _ _ fact154 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact237 : ¬(SecondCountableTopology (sp47)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact238 : ¬(BaireSpace (sp47)) :=
  propLogic56 _ _ _ fact158 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact239 : T0Space (sp47) :=
  propLogic55 _ _ _ Shared01.fact130 fact160 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact240 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic56 _ _ _ fact119 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact241 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact50 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact242 : ¬(T1Space (sp20)) :=
  propLogic57 _ _ _ fact241 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact243 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact52 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact244 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic57 _ _ _ fact243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact245 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact57 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact246 : ¬(T2Space (sp20)) :=
  propLogic57 _ _ _ fact245 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact247 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic56 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact248 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic56 _ _ _ fact126 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact249 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic56 _ _ _ fact128 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact250 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic56 _ _ _ fact130 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact251 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact53 Shared01.fact186 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact252 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic55 _ _ _ fact251 fact132 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact253 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic56 _ _ _ fact134 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact254 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic56 _ _ _ fact136 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact255 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact42 Shared01.fact176 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact256 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic55 _ _ _ fact255 fact138 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact257 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact36 Shared01.fact170 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact258 : CompactSpace (sp20) :=
  propLogic55 _ _ _ fact257 fact141 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact259 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact41 Shared01.fact175 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact260 : LocallyCompactSpace (sp20) :=
  propLogic55 _ _ _ fact259 fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact261 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact37 Shared01.fact172 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact262 : PrespectralSpace (sp20) :=
  propLogic55 _ _ _ fact261 fact145 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact263 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
private theorem fact264 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic55 _ _ _ fact263 fact229 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact265 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := TopologyByExample.DomainTheorySeedValues.eitherOr_not_noetherianSpace
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic57 _ _ _ fact265 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact267 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact59 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic57 _ _ _ fact267 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact269 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic5 _ _ fact265 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact270 : ¬(Finite (sp20)) :=
  propLogic57 _ _ _ fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact271 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact43 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact272 : ¬(Countable (sp20)) :=
  propLogic57 _ _ _ fact271 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact273 : ¬(FirstCountableTopology (sp20)) :=
  propLogic56 _ _ _ fact154 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact274 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic78 _ _ _ Shared03.fact54 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact275 : ¬(SecondCountableTopology (sp20)) :=
  propLogic57 _ _ _ fact274 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact276 : ¬(BaireSpace (sp20)) :=
  propLogic56 _ _ _ fact158 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact277 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact47 Shared01.fact185 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact278 : T0Space (sp20) :=
  propLogic55 _ _ _ fact277 fact160 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact279 : TopologicalSpace.NoetherianSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact162 fact15 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact280 : ¬(Finite (sp57)) :=
  propLogic49 _ _ _ Shared03.fact170 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact281 : TopologyByExample.TDSpace (sp63) :=
  propLogic26 _ _ _ Shared03.fact262 Shared03.fact178 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact282 : TopologyByExample.TDSpace (sp59) :=
  propLogic55 _ _ _ Shared00.fact227 fact281 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp63)))
private theorem fact283 : ¬(T1Space (sp63)) :=
  have _h584 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h585 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact179 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact284 : ¬(T1Space (sp59)) :=
  propLogic56 _ _ _ fact283 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp63)))
private theorem fact285 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h590 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h591 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic47 _ _ _ Shared03.fact172 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact286 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic56 _ _ _ fact285 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact287 : ¬(T2Space (sp63)) :=
  have _h596 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h597 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact180 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact288 : ¬(T2Space (sp59)) :=
  propLogic56 _ _ _ fact287 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp63)))
private theorem fact289 : ¬(TopologyByExample.DSpace (sp63)) :=
  have _h602 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h603 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact169 («conditional_rule.product-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact290 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic56 _ _ _ fact289 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact291 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  have _h608 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h609 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic39 _ _ _ _ _ Shared03.fact176 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact292 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic56 _ _ _ fact291 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp63)))
private theorem fact293 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  have _h614 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h615 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact177 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact294 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic56 _ _ _ fact293 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp63)))
private theorem fact295 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h620 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h621 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact261 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact296 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic56 _ _ _ fact295 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp63)))
private theorem fact297 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h626 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h627 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic70 _ _ _ _ _ Shared03.fact278 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact298 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic56 _ _ _ fact297 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp63)))
private theorem fact299 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h632 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h633 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact264 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact300 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic56 _ _ _ fact299 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact301 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h638 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h639 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact263 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact302 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic56 _ _ _ fact301 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact303 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic57 _ _ _ Shared00.fact222 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp63)))
private theorem fact304 : ¬(CompactSpace (sp59)) :=
  propLogic57 _ _ _ Shared00.fact214 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp63)))
private theorem fact305 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp63)))
private theorem fact306 : ¬(PrespectralSpace (sp59)) :=
  propLogic57 _ _ _ Shared00.fact215 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp63)))
private theorem fact307 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h652 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h653 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ _ _ Shared03.fact267 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact308 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic56 _ _ _ fact307 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp63)))
private theorem fact309 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h658 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h659 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact277 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact310 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic56 _ _ _ fact309 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp63)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h664 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h665 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact182 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact312 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic56 _ _ _ fact311 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp63)))
private theorem fact313 : ¬(Finite (sp63)) :=
  have _h670 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h671 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact170 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact314 : ¬(Finite (sp59)) :=
  propLogic56 _ _ _ fact313 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp63)))
private theorem fact315 : Countable (sp63) :=
  propLogic26 _ _ _ Shared03.fact273 Shared03.fact168 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact316 : Countable (sp59) :=
  propLogic55 _ _ _ Shared00.fact205 fact315 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp63)))
private theorem fact317 : FirstCountableTopology (sp63) :=
  propLogic26 _ _ _ Shared03.fact275 Shared03.fact171 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact318 : FirstCountableTopology (sp59) :=
  propLogic55 _ _ _ Shared00.fact225 fact317 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp63)))
private theorem fact319 : SecondCountableTopology (sp63) :=
  propLogic26 _ _ _ Shared03.fact272 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact320 : SecondCountableTopology (sp59) :=
  propLogic55 _ _ _ Shared00.fact229 fact319 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp63)))
private theorem fact321 : ¬(BaireSpace (sp63)) :=
  have _h688 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h689 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic46 _ _ _ _ _ _ _ Shared03.fact160 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact322 : ¬(BaireSpace (sp59)) :=
  propLogic56 _ _ _ fact321 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp63)))
private theorem fact323 : T0Space (sp63) :=
  propLogic26 _ _ _ Shared03.fact280 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : T0Space (sp59) :=
  propLogic55 _ _ _ Shared00.fact230 fact323 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp63)))
private theorem fact325 : TopologyByExample.TDSpace (sp67) :=
  propLogic1 _ _ _ Shared03.fact262 Shared00.fact227 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact326 : TopologyByExample.TDSpace (sp66) :=
  propLogic54 _ _ _ Shared01.fact95 fact325 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact327 : T1Space (sp67) :=
  propLogic1 _ _ _ Shared03.fact258 Shared00.fact208 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact328 : T1Space (sp66) :=
  propLogic54 _ _ _ Shared01.fact68 fact327 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact329 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic43 _ _ _ Shared01.fact94 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact330 : ¬(T2Space (sp66)) :=
  propLogic43 _ _ _ Shared01.fact98 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact331 : TopologyByExample.DSpace (sp67) :=
  propLogic1 _ _ _ Shared03.fact274 Shared00.fact223 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact332 : TopologyByExample.DSpace (sp66) :=
  propLogic54 _ _ _ Shared01.fact69 fact331 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact333 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic43 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact334 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic43 _ _ _ Shared01.fact71 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact335 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic43 _ _ _ Shared01.fact67 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact336 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic43 _ _ _ Shared01.fact96 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic43 _ _ _ Shared01.fact73 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic43 _ _ _ Shared01.fact72 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact339 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h726 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h727 : Nonempty ℚ := inferInstance
  propLogic51 _ _ _ Shared00.fact222 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact340 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic41 _ _ _ fact339 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact341 : ¬(CompactSpace (sp67)) :=
  have _h732 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h733 : Nonempty ℚ := inferInstance
  propLogic51 _ _ _ Shared00.fact214 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact342 : ¬(CompactSpace (sp66)) :=
  propLogic41 _ _ _ fact341 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact343 : ¬(LocallyCompactSpace (sp67)) :=
  have _h738 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h739 : Nonempty ℚ := inferInstance
  propLogic60 _ _ _ Shared00.fact201 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact344 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic41 _ _ _ fact343 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact345 : ¬(PrespectralSpace (sp67)) :=
  have _h744 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h745 : Nonempty ℚ := inferInstance
  propLogic51 _ _ _ Shared00.fact215 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact346 : ¬(PrespectralSpace (sp66)) :=
  propLogic41 _ _ _ fact345 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact347 : ¬(TopologyByExample.CoherentSpace (sp67)) :=
  have _h750 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h751 : Nonempty ℚ := inferInstance
  propLogic61 _ _ _ _ _ Shared03.fact267 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact348 : ¬(TopologyByExample.CoherentSpace (sp66)) :=
  propLogic41 _ _ _ fact347 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact349 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h756 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h757 : Nonempty ℚ := inferInstance
  propLogic51 _ _ _ Shared00.fact226 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact350 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic41 _ _ _ fact349 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact351 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic43 _ _ _ Shared01.fact101 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact352 : ¬(Finite (sp66)) :=
  propLogic43 _ _ _ Shared01.fact91 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact353 : Countable (sp67) :=
  propLogic1 _ _ _ Shared03.fact273 Shared00.fact205 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact354 : Countable (sp66) :=
  propLogic54 _ _ _ Shared01.fact74 fact353 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact355 : FirstCountableTopology (sp67) :=
  propLogic1 _ _ _ Shared03.fact275 Shared00.fact225 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact356 : FirstCountableTopology (sp66) :=
  propLogic54 _ _ _ Shared01.fact93 fact355 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact357 : SecondCountableTopology (sp67) :=
  propLogic1 _ _ _ Shared03.fact272 Shared00.fact229 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact358 : SecondCountableTopology (sp66) :=
  propLogic54 _ _ _ Shared01.fact92 fact357 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact359 : ¬(BaireSpace (sp66)) :=
  propLogic43 _ _ _ Shared01.fact77 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact360 : T0Space (sp67) :=
  propLogic1 _ _ _ Shared03.fact280 Shared00.fact230 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact361 : T0Space (sp66) :=
  propLogic54 _ _ _ Shared01.fact90 fact360 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp67)))
private theorem fact362 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h783 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h784 : Nonempty ℚ := inferInstance
  propLogic53 _ _ _ Shared03.fact276 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact363 : ¬(T2Space (sp67)) :=
  have _h787 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h788 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact281 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact364 : TopologyByExample.SoberSpace (sp67) :=
  propLogic1 _ _ _ Shared03.fact279 Shared00.fact221 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact365 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic0 _ _ fact364 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp67)))
private theorem fact366 : ¬(AlexandrovDiscrete (sp67)) :=
  have _h795 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h796 : Nonempty ℚ := inferInstance
  propLogic51 _ _ _ Shared00.fact202 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact367 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h799 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h800 : Nonempty ℚ := inferInstance
  propLogic76 _ _ _ _ _ Shared00.fact228 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact368 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h803 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h804 : Nonempty ℚ := inferInstance
  propLogic51 _ _ _ Shared00.fact204 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact369 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h807 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h808 : Nonempty ℚ := inferInstance
  propLogic51 _ _ _ Shared00.fact203 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact370 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h811 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h812 : Nonempty ℚ := inferInstance
  propLogic49 _ _ _ Shared03.fact284 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact371 : ¬(Finite (sp67)) :=
  have _h815 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h816 : Nonempty ℚ := inferInstance
  propLogic51 _ _ _ Shared00.fact224 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact372 : ¬(BaireSpace (sp67)) :=
  have _h819 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h820 : Nonempty ℚ := inferInstance
  propLogic59 _ _ _ _ _ _ _ Shared00.fact211 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact373 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic57 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact374 : ¬(T1Space (sp18)) :=
  propLogic57 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact375 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic57 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact376 : ¬(T2Space (sp18)) :=
  propLogic57 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact377 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic41 _ _ _ fact289 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact378 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic56 _ _ _ fact377 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact379 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic41 _ _ _ fact291 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact380 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic56 _ _ _ fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact381 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic41 _ _ _ fact293 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact382 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic56 _ _ _ fact381 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact383 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic57 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact384 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic41 _ _ _ fact297 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact385 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic56 _ _ _ fact384 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact386 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic41 _ _ _ fact299 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact387 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic56 _ _ _ fact386 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact388 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic41 _ _ _ fact301 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact389 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic56 _ _ _ fact388 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact390 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic26 _ _ _ Shared03.fact271 Shared03.fact167 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact391 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact98 fact390 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact392 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic55 _ _ _ Shared01.fact206 fact391 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact393 : ¬(CompactSpace (sp44)) :=
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact394 : ¬(CompactSpace (sp18)) :=
  propLogic56 _ _ _ fact393 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact395 : LocallyCompactSpace (sp63) :=
  propLogic26 _ _ _ Shared03.fact270 Shared03.fact166 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact396 : LocallyCompactSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact97 fact395 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact397 : LocallyCompactSpace (sp18) :=
  propLogic55 _ _ _ Shared01.fact197 fact396 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact398 : PrespectralSpace (sp63) :=
  propLogic26 _ _ _ Shared03.fact269 Shared03.fact165 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact399 : PrespectralSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact95 fact398 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact400 : PrespectralSpace (sp18) :=
  propLogic55 _ _ _ Shared01.fact205 fact399 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact401 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic41 _ _ _ fact307 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact402 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic56 _ _ _ fact401 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact403 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact404 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic56 _ _ _ fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact405 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic57 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact406 : ¬(Finite (sp18)) :=
  propLogic57 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact407 : Countable (sp44) :=
  propLogic54 _ _ _ Shared03.fact99 fact315 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact408 : Countable (sp18) :=
  propLogic55 _ _ _ Shared01.fact207 fact407 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact409 : FirstCountableTopology (sp44) :=
  propLogic54 _ _ _ Shared03.fact102 fact317 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact410 : FirstCountableTopology (sp18) :=
  propLogic55 _ _ _ Shared01.fact210 fact409 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact411 : SecondCountableTopology (sp44) :=
  propLogic54 _ _ _ Shared03.fact112 fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact412 : SecondCountableTopology (sp18) :=
  propLogic55 _ _ _ Shared01.fact209 fact411 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact413 : ¬(BaireSpace (sp44)) :=
  propLogic41 _ _ _ fact321 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact414 : ¬(BaireSpace (sp18)) :=
  propLogic56 _ _ _ fact413 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact415 : T0Space (sp44) :=
  propLogic54 _ _ _ Shared03.fact115 fact323 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact416 : T0Space (sp18) :=
  propLogic55 _ _ _ Shared01.fact192 fact415 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact417 : TopologyByExample.TDSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact116 fact281 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact418 : ¬(T1Space (sp44)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact419 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic43 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact420 : ¬(T2Space (sp44)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact421 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic41 _ _ _ fact295 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic43 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact423 : ¬(Finite (sp44)) :=
  propLogic43 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact424 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic43 _ _ _ Shared01.fact193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact425 : ¬(T1Space (sp41)) :=
  propLogic43 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact426 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic43 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact427 : ¬(T2Space (sp41)) :=
  propLogic43 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact428 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic41 _ _ _ fact289 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact429 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic41 _ _ _ fact291 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact430 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic41 _ _ _ fact293 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact431 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic43 _ _ _ Shared01.fact194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact432 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic41 _ _ _ fact297 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact433 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic41 _ _ _ fact299 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact434 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic41 _ _ _ fact301 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact435 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic54 _ _ _ Shared01.fact206 fact390 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact436 : CompactSpace (sp63) :=
  propLogic26 _ _ _ Shared03.fact268 Shared03.fact164 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact437 : CompactSpace (sp41) :=
  propLogic54 _ _ _ Shared01.fact204 fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact438 : LocallyCompactSpace (sp41) :=
  propLogic54 _ _ _ Shared01.fact197 fact395 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact439 : PrespectralSpace (sp41) :=
  propLogic54 _ _ _ Shared01.fact205 fact398 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact440 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic41 _ _ _ fact307 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact441 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic41 _ _ _ fact309 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact442 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic43 _ _ _ Shared01.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact443 : ¬(Finite (sp41)) :=
  propLogic43 _ _ _ Shared01.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact444 : Countable (sp41) :=
  propLogic54 _ _ _ Shared01.fact207 fact315 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact445 : FirstCountableTopology (sp41) :=
  propLogic54 _ _ _ Shared01.fact210 fact317 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact446 : SecondCountableTopology (sp41) :=
  propLogic54 _ _ _ Shared01.fact209 fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact447 : ¬(BaireSpace (sp41)) :=
  propLogic41 _ _ _ fact321 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact448 : T0Space (sp41) :=
  propLogic54 _ _ _ Shared01.fact192 fact323 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact449 : ¬(TopologyByExample.TDSpace (sp61)) :=
  have _h977 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h978 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic51 _ _ _ Shared02.fact278 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact450 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic56 _ _ _ fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact451 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic41 _ _ _ fact450 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact452 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact201 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact453 : ¬(T1Space (sp1)) :=
  propLogic43 _ _ _ fact452 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact454 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact194 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact455 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic43 _ _ _ fact454 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact456 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact202 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact457 : ¬(T2Space (sp1)) :=
  propLogic43 _ _ _ fact456 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact458 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact191 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact459 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic43 _ _ _ fact458 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact460 : ¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact198 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact461 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic43 _ _ _ fact460 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact462 : ¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact199 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact463 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic43 _ _ _ fact462 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact464 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1009 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1010 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact465 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic56 _ _ _ fact464 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact466 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic41 _ _ _ fact465 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact467 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared01.fact127 Shared02.fact195 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact468 : TopologyByExample.CSpace (sp61) :=
  propLogic1 _ _ _ Shared02.fact209 Shared02.fact268 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact469 : TopologyByExample.DSpace (sp61) :=
  propLogic1 _ _ _ Shared02.fact217 Shared02.fact270 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact470 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic16 _ _ _ fact468 fact469 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp61)))
private theorem fact471 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic55 _ _ _ fact8 fact470 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact472 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic54 _ _ _ fact467 fact471 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact473 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1029 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1030 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact474 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic56 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact475 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic41 _ _ _ fact474 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact476 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic57 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact477 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic41 _ _ _ fact476 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact478 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared01.fact120 Shared02.fact189 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact479 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic1 _ _ _ Shared02.fact215 Shared02.fact276 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact480 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic55 _ _ _ fact18 fact479 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact481 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic54 _ _ _ fact478 fact480 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact482 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact483 : ¬(CompactSpace (sp1)) :=
  propLogic43 _ _ _ fact482 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact484 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared01.fact119 Shared02.fact188 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact485 : LocallyCompactSpace (sp61) :=
  propLogic1 _ _ _ Shared02.fact214 Shared02.fact269 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact486 : LocallyCompactSpace (sp28) :=
  propLogic55 _ _ _ fact17 fact485 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact487 : LocallyCompactSpace (sp1) :=
  propLogic54 _ _ _ fact484 fact486 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact488 : ¬(PrespectralSpace (sp61)) :=
  have _h1061 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1062 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic51 _ _ _ Shared02.fact266 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact489 : ¬(PrespectralSpace (sp28)) :=
  propLogic56 _ _ _ fact488 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact490 : ¬(PrespectralSpace (sp1)) :=
  propLogic41 _ _ _ fact489 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact491 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h1069 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1070 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic61 _ _ _ _ _ Shared02.fact210 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact492 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic56 _ _ _ fact491 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact493 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic41 _ _ _ fact492 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact495 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic43 _ _ _ fact494 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact496 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact204 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact497 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic43 _ _ _ fact496 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact498 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact499 : ¬(Finite (sp1)) :=
  propLogic43 _ _ _ fact498 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact500 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact501 : ¬(Countable (sp1)) :=
  propLogic43 _ _ _ fact500 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact502 : ¬(FirstCountableTopology (sp28)) :=
  propLogic57 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact503 : ¬(FirstCountableTopology (sp1)) :=
  propLogic41 _ _ _ fact502 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact504 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact505 : ¬(SecondCountableTopology (sp1)) :=
  propLogic43 _ _ _ fact504 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact506 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared01.fact108 Shared02.fact182 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact507 : BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instBaireSpace
private theorem fact508 : BaireSpace (sp61) :=
  have _h1103 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1104 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared02.fact208 Shared02.fact269 Shared02.fact272 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact509 : BaireSpace (sp28) :=
  propLogic55 _ _ _ fact507 fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact510 : BaireSpace (sp1) :=
  propLogic54 _ _ _ fact506 fact509 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact511 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared01.fact130 Shared02.fact197 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact512 : T0Space (sp61) :=
  propLogic1 _ _ _ Shared02.fact229 Shared02.fact262 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact513 : T0Space (sp28) :=
  propLogic55 _ _ _ fact38 fact512 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact514 : T0Space (sp1) :=
  propLogic54 _ _ _ fact511 fact513 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp28)))
private theorem fact515 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic56 _ _ _ fact450 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact516 : ¬(T1Space (sp61)) :=
  have _h1121 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1122 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact231 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact517 : ¬(T1Space (sp28)) :=
  propLogic56 _ _ _ fact516 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact518 : ¬(T1Space (sp14)) :=
  propLogic56 _ _ _ fact517 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact519 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1129 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1130 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic53 _ _ _ Shared02.fact221 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic56 _ _ _ fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact521 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic56 _ _ _ fact520 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact522 : ¬(T2Space (sp61)) :=
  have _h1137 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1138 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact232 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact523 : ¬(T2Space (sp28)) :=
  propLogic56 _ _ _ fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact524 : ¬(T2Space (sp14)) :=
  propLogic56 _ _ _ fact523 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact525 : TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instDSpace
private theorem fact526 : TopologyByExample.DSpace (sp28) :=
  propLogic55 _ _ _ fact525 fact469 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact527 : TopologyByExample.DSpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact123 fact526 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact528 : TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instSoberSpace
private theorem fact529 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact530 : TopologyByExample.SoberSpace (sp61) :=
  propLogic1 _ _ _ Shared02.fact228 Shared02.fact271 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact531 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic0 _ _ fact530 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact532 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic55 _ _ _ fact529 fact531 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact533 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact132 fact532 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact534 : TopologyByExample.SoberSpace (sp28) :=
  propLogic55 _ _ _ fact528 fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact535 : TopologyByExample.SoberSpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact129 fact534 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact536 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic56 _ _ _ fact465 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact537 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact127 fact471 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact538 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic56 _ _ _ fact474 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact539 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic56 _ _ _ fact476 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact540 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact120 fact480 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact541 : ¬(CompactSpace (sp14)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact542 : LocallyCompactSpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact119 fact486 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact543 : ¬(PrespectralSpace (sp14)) :=
  propLogic56 _ _ _ fact489 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact544 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic56 _ _ _ fact492 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact545 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact546 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1183 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1184 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact234 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact547 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic56 _ _ _ fact546 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact548 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic56 _ _ _ fact547 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact549 : ¬(Finite (sp14)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact550 : ¬(Countable (sp14)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact551 : ¬(FirstCountableTopology (sp14)) :=
  propLogic56 _ _ _ fact502 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact552 : ¬(SecondCountableTopology (sp14)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact553 : BaireSpace (sp14) :=
  propLogic55 _ _ _ Shared01.fact108 fact509 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact554 : T0Space (sp14) :=
  propLogic55 _ _ _ Shared01.fact130 fact513 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp28)))
private theorem fact555 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic41 _ _ _ fact450 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact556 : ¬(T1Space (sp5)) :=
  propLogic43 _ _ _ Shared02.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact557 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic43 _ _ _ Shared02.fact194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact558 : ¬(T2Space (sp5)) :=
  propLogic43 _ _ _ Shared02.fact202 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact559 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic43 _ _ _ Shared02.fact191 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact560 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic43 _ _ _ Shared02.fact198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact561 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic43 _ _ _ Shared02.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact562 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic41 _ _ _ fact465 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact563 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact195 fact471 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact564 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic41 _ _ _ fact474 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact565 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic41 _ _ _ fact476 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact566 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact189 fact480 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact567 : CompactSpace (sp61) :=
  propLogic1 _ _ _ Shared02.fact211 Shared02.fact275 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact568 : CompactSpace (sp28) :=
  propLogic55 _ _ _ fact140 fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact569 : CompactSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact186 fact568 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact570 : LocallyCompactSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact188 fact486 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact571 : ¬(PrespectralSpace (sp5)) :=
  propLogic41 _ _ _ fact489 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact572 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic41 _ _ _ fact492 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact573 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1239 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1240 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact223 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact574 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic56 _ _ _ fact573 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact575 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic41 _ _ _ fact574 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact576 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic43 _ _ _ Shared02.fact204 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact577 : ¬(Finite (sp5)) :=
  propLogic43 _ _ _ Shared02.fact192 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact578 : ¬(Countable (sp61)) :=
  have _h1251 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1252 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic51 _ _ _ Shared02.fact264 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact579 : ¬(Countable (sp28)) :=
  propLogic56 _ _ _ fact578 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact580 : ¬(Countable (sp5)) :=
  propLogic41 _ _ _ fact579 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact581 : ¬(FirstCountableTopology (sp5)) :=
  propLogic41 _ _ _ fact502 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact582 : ¬(SecondCountableTopology (sp28)) :=
  propLogic57 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact583 : ¬(SecondCountableTopology (sp5)) :=
  propLogic41 _ _ _ fact582 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact584 : BaireSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact182 fact509 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact585 : T0Space (sp5) :=
  propLogic54 _ _ _ Shared02.fact197 fact513 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp28)))
private theorem fact586 : ¬(Finite (sp61)) :=
  have _h1268 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1269 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact218 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact587 : ¬(Finite (sp28)) :=
  propLogic56 _ _ _ fact586 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp61)))
private theorem fact588 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic41 _ _ _ fact66 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact589 : ¬(T1Space (sp16)) :=
  propLogic43 _ _ _ Shared02.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact590 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic43 _ _ _ Shared02.fact194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact591 : ¬(T2Space (sp16)) :=
  propLogic43 _ _ _ Shared02.fact202 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact592 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic43 _ _ _ Shared02.fact191 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact593 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic43 _ _ _ Shared02.fact198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact594 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic43 _ _ _ Shared02.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact595 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic41 _ _ _ fact75 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact596 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic54 _ _ _ Shared02.fact195 fact80 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact597 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic41 _ _ _ fact83 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact598 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic41 _ _ _ fact85 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact599 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic54 _ _ _ Shared02.fact189 fact88 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact600 : ¬(CompactSpace (sp16)) :=
  propLogic41 _ _ _ fact91 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact601 : LocallyCompactSpace (sp16) :=
  propLogic54 _ _ _ Shared02.fact188 fact94 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact602 : PrespectralSpace (sp16) :=
  propLogic54 _ _ _ Shared02.fact187 fact97 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact603 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic41 _ _ _ fact100 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact604 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic41 _ _ _ fact103 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact605 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic43 _ _ _ Shared02.fact204 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact606 : ¬(Finite (sp16)) :=
  propLogic43 _ _ _ Shared02.fact192 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact607 : ¬(Countable (sp16)) :=
  propLogic41 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact608 : ¬(FirstCountableTopology (sp16)) :=
  propLogic41 _ _ _ fact110 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact609 : ¬(SecondCountableTopology (sp16)) :=
  propLogic41 _ _ _ fact113 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact610 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h1319 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1321 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1321
  have h1322 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1321
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1322
  have _h1320 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1321
    let h_infinite := h1322
    exact (inferInstance))
  propLogic64 _ _ _ _ _ _ _ Shared02.fact208 Shared01.fact119 Shared01.fact132 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact611 : BaireSpace (sp46) :=
  propLogic55 _ _ _ fact507 fact610 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact612 : BaireSpace (sp16) :=
  propLogic54 _ _ _ Shared02.fact182 fact611 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact613 : T0Space (sp16) :=
  propLogic54 _ _ _ Shared02.fact197 fact117 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact614 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1330 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1332 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1332
  have h1333 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1332
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1333
  have _h1331 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1332
    let h_infinite := h1333
    exact (inferInstance))
  propLogic49 _ _ _ Shared02.fact231 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact615 : ¬(T1Space (sp46)) :=
  propLogic56 _ _ _ fact614 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact616 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1338 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1340 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1340
  have h1341 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1340
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1341
  have _h1339 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1340
    let h_infinite := h1341
    exact (inferInstance))
  propLogic53 _ _ _ Shared02.fact221 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact617 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic56 _ _ _ fact616 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact618 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1346 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1348 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1348
  have h1349 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1348
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1349
  have _h1347 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1348
    let h_infinite := h1349
    exact (inferInstance))
  propLogic49 _ _ _ Shared02.fact232 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact619 : ¬(T2Space (sp46)) :=
  propLogic56 _ _ _ fact618 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact620 : TopologyByExample.DSpace (sp46) :=
  propLogic55 _ _ _ fact525 fact78 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact621 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ Shared02.fact228 Shared01.fact129 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact622 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact621 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact623 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic55 _ _ _ fact529 fact622 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact624 : TopologyByExample.SoberSpace (sp46) :=
  propLogic55 _ _ _ fact528 fact621 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact625 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1364 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1366 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1366
  have h1367 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1366
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1367
  have _h1365 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1366
    let h_infinite := h1367
    exact (inferInstance))
  propLogic49 _ _ _ Shared02.fact234 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact626 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic56 _ _ _ fact625 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact627 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1372 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1374 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1374
  have h1375 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1374
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1375
  have _h1373 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1374
    let h_infinite := h1375
    exact (inferInstance))
  propLogic51 _ _ _ Shared01.fact114 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact628 : ¬(Finite (sp46)) :=
  propLogic56 _ _ _ fact627 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact629 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic51 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact630 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic56 _ _ _ fact629 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact631 : ¬(T1Space (sp31)) :=
  propLogic57 _ _ _ Shared02.fact231 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact632 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic57 _ _ _ Shared02.fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact633 : ¬(T2Space (sp31)) :=
  propLogic57 _ _ _ Shared02.fact232 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact634 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic49 _ _ _ Shared02.fact191 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact635 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic56 _ _ _ fact634 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact636 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic49 _ _ _ Shared02.fact198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact637 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic56 _ _ _ fact636 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact638 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic49 _ _ _ Shared02.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact639 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic56 _ _ _ fact638 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact640 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic51 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact641 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic56 _ _ _ fact640 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact642 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic58 _ _ _ Shared02.fact195 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact643 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic55 _ _ _ Shared02.fact226 fact642 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact644 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic51 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic56 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic51 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact647 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic56 _ _ _ fact646 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact648 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic58 _ _ _ Shared02.fact189 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact649 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic55 _ _ _ Shared02.fact215 fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact650 : CompactSpace (sp54) :=
  propLogic58 _ _ _ Shared02.fact186 fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact651 : CompactSpace (sp31) :=
  propLogic55 _ _ _ Shared02.fact211 fact650 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact652 : LocallyCompactSpace (sp54) :=
  propLogic58 _ _ _ Shared02.fact188 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact653 : LocallyCompactSpace (sp31) :=
  propLogic55 _ _ _ Shared02.fact214 fact652 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact654 : PrespectralSpace (sp54) :=
  propLogic58 _ _ _ Shared02.fact187 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact655 : PrespectralSpace (sp31) :=
  propLogic55 _ _ _ Shared02.fact212 fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact656 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic57 _ _ _ Shared02.fact210 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact657 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic57 _ _ _ Shared02.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact658 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic57 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact659 : ¬(Finite (sp31)) :=
  propLogic57 _ _ _ Shared02.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact660 : ¬(Countable (sp54)) :=
  propLogic51 _ _ _ fact151 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact661 : ¬(Countable (sp31)) :=
  propLogic56 _ _ _ fact660 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact662 : ¬(FirstCountableTopology (sp54)) :=
  propLogic51 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact663 : ¬(FirstCountableTopology (sp31)) :=
  propLogic56 _ _ _ fact662 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact664 : ¬(SecondCountableTopology (sp54)) :=
  propLogic51 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact665 : ¬(SecondCountableTopology (sp31)) :=
  propLogic56 _ _ _ fact664 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact666 : BaireSpace (sp54) :=
  propLogic58 _ _ _ Shared02.fact182 fact507 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact667 : BaireSpace (sp31) :=
  propLogic55 _ _ _ Shared02.fact208 fact666 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact668 : T0Space (sp54) :=
  propLogic58 _ _ _ Shared02.fact197 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact669 : T0Space (sp31) :=
  propLogic55 _ _ _ Shared02.fact229 fact668 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact670 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic51 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact671 : ¬(T1Space (sp58)) :=
  propLogic49 _ _ _ Shared02.fact231 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact672 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact673 : ¬(T2Space (sp58)) :=
  propLogic49 _ _ _ Shared02.fact232 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact674 : TopologyByExample.DSpace (sp58) :=
  propLogic58 _ _ _ Shared02.fact217 fact525 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact675 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic58 _ _ _ Shared02.fact233 fact529 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact676 : TopologyByExample.SoberSpace (sp58) :=
  propLogic58 _ _ _ Shared02.fact228 fact528 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic51 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic51 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact679 : CompactSpace (sp58) :=
  propLogic58 _ _ _ Shared02.fact211 fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact680 : PrespectralSpace (sp58) :=
  propLogic58 _ _ _ Shared02.fact212 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact681 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact682 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact683 : ¬(Finite (sp58)) :=
  propLogic49 _ _ _ Shared02.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact684 : ¬(Countable (sp58)) :=
  propLogic51 _ _ _ fact151 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact685 : BaireSpace (sp58) :=
  propLogic58 _ _ _ Shared02.fact208 fact507 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact686 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic41 _ _ _ Shared02.fact278 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact687 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic43 _ _ _ fact686 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (sp54)))
private theorem fact688 : ¬(T1Space (sp65)) :=
  propLogic41 _ _ _ Shared02.fact279 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact689 : ¬(T1Space (sp9)) :=
  propLogic43 _ _ _ fact688 («conditional_rule.sum-t1» (X := (sp65)) (Y := (sp54)))
private theorem fact690 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic41 _ _ _ Shared02.fact281 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact691 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic43 _ _ _ fact690 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (sp54)))
private theorem fact692 : ¬(T2Space (sp65)) :=
  propLogic41 _ _ _ Shared02.fact284 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact693 : ¬(T2Space (sp9)) :=
  propLogic43 _ _ _ fact692 («conditional_rule.sum-t2» (X := (sp65)) (Y := (sp54)))
private theorem fact694 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic41 _ _ _ fact634 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (sp54)))
private theorem fact695 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic41 _ _ _ fact636 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (sp54)))
private theorem fact696 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic41 _ _ _ fact638 («conditional_rule.sum-sober» (X := (sp65)) (Y := (sp54)))
private theorem fact697 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic41 _ _ _ Shared02.fact265 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact698 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic43 _ _ _ fact697 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (sp54)))
private theorem fact699 : TopologyByExample.ScottTopologySpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact127 Shared02.fact283 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact700 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic54 _ _ _ fact699 fact642 («conditional_rule.sum-scott» (X := (sp65)) (Y := (sp54)))
private theorem fact701 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic41 _ _ _ Shared02.fact267 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact702 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic43 _ _ _ fact701 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (sp54)))
private theorem fact703 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic41 _ _ _ fact646 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (sp54)))
private theorem fact704 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact120 Shared02.fact276 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact705 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic54 _ _ _ fact704 fact648 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (sp54)))
private theorem fact706 : ¬(CompactSpace (sp65)) :=
  propLogic43 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact707 : ¬(CompactSpace (sp9)) :=
  propLogic43 _ _ _ fact706 («conditional_rule.sum-compact» (X := (sp65)) (Y := (sp54)))
private theorem fact708 : LocallyCompactSpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact119 Shared02.fact269 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact709 : LocallyCompactSpace (sp9) :=
  propLogic54 _ _ _ fact708 fact652 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (sp54)))
private theorem fact710 : ¬(PrespectralSpace (sp65)) :=
  propLogic41 _ _ _ Shared02.fact266 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact711 : ¬(PrespectralSpace (sp9)) :=
  propLogic43 _ _ _ fact710 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (sp54)))
private theorem fact712 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact113 Shared02.fact274 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact713 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic58 _ _ _ Shared02.fact185 fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact714 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic54 _ _ _ fact712 fact713 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (sp54)))
private theorem fact715 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic43 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact716 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic43 _ _ _ fact715 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (sp54)))
private theorem fact717 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic41 _ _ _ Shared02.fact285 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact718 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic43 _ _ _ fact717 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (sp54)))
private theorem fact719 : ¬(Finite (sp65)) :=
  propLogic43 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact720 : ¬(Finite (sp9)) :=
  propLogic43 _ _ _ fact719 («conditional_rule.sum-finite» (X := (sp65)) (Y := (sp54)))
private theorem fact721 : ¬(Countable (sp65)) :=
  propLogic43 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact722 : ¬(Countable (sp9)) :=
  propLogic43 _ _ _ fact721 («conditional_rule.sum-countable» (X := (sp65)) (Y := (sp54)))
private theorem fact723 : ¬(FirstCountableTopology (sp9)) :=
  propLogic41 _ _ _ fact662 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (sp54)))
private theorem fact724 : ¬(SecondCountableTopology (sp65)) :=
  propLogic43 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact725 : ¬(SecondCountableTopology (sp9)) :=
  propLogic43 _ _ _ fact724 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (sp54)))
private theorem fact726 : BaireSpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact108 Shared02.fact273 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact727 : BaireSpace (sp9) :=
  propLogic54 _ _ _ fact726 fact666 («conditional_rule.sum-baire» (X := (sp65)) (Y := (sp54)))
private theorem fact728 : T0Space (sp65) :=
  propLogic54 _ _ _ Shared01.fact130 Shared02.fact262 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact729 : T0Space (sp9) :=
  propLogic54 _ _ _ fact728 fact668 («conditional_rule.sum-t0» (X := (sp65)) (Y := (sp54)))
private theorem fact730 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic41 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact731 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic56 _ _ _ fact730 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact732 : ¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact733 : ¬(T1Space (sp52)) :=
  propLogic41 _ _ _ fact732 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact734 : ¬(T1Space (sp36)) :=
  propLogic56 _ _ _ fact733 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact735 : ¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact736 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic11 _ _ _ fact15 fact735 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact737 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic41 _ _ _ fact736 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact738 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic56 _ _ _ fact737 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact739 : ¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact732 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact740 : ¬(T2Space (sp52)) :=
  propLogic41 _ _ _ fact739 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact741 : ¬(T2Space (sp36)) :=
  propLogic56 _ _ _ fact740 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact742 : TopologyByExample.DSpace (sp52) :=
  propLogic54 _ _ _ Shared02.fact270 fact525 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact743 : TopologyByExample.DSpace (sp36) :=
  propLogic55 _ _ _ Shared01.fact123 fact742 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact744 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic54 _ _ _ Shared02.fact272 fact529 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact745 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic55 _ _ _ Shared01.fact132 fact744 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact746 : TopologyByExample.SoberSpace (sp52) :=
  propLogic54 _ _ _ Shared02.fact271 fact528 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact747 : TopologyByExample.SoberSpace (sp36) :=
  propLogic55 _ _ _ Shared01.fact129 fact746 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact748 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic41 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact749 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic56 _ _ _ fact748 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact750 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic54 _ _ _ Shared02.fact283 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact751 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic55 _ _ _ Shared01.fact127 fact750 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact752 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic41 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact753 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic56 _ _ _ fact752 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact754 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic41 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact755 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic56 _ _ _ fact754 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact756 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic54 _ _ _ Shared02.fact276 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact757 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic55 _ _ _ Shared01.fact120 fact756 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact758 : ¬(CompactSpace (sp36)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact759 : LocallyCompactSpace (sp52) :=
  propLogic54 _ _ _ Shared02.fact269 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact760 : LocallyCompactSpace (sp36) :=
  propLogic55 _ _ _ Shared01.fact119 fact759 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact761 : ¬(PrespectralSpace (sp52)) :=
  propLogic43 _ _ _ Shared02.fact266 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact762 : ¬(PrespectralSpace (sp36)) :=
  propLogic56 _ _ _ fact761 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact763 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic54 _ _ _ Shared02.fact274 fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact764 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic55 _ _ _ Shared01.fact113 fact763 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact765 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact766 : ¬(TotallySeparatedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact739 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact767 : ¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic18 _ _ _ fact38 fact766 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact768 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic41 _ _ _ fact767 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact769 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic56 _ _ _ fact768 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact770 : ¬(Finite (sp36)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact771 : ¬(Countable (sp36)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact772 : ¬(FirstCountableTopology (sp52)) :=
  propLogic41 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact773 : ¬(FirstCountableTopology (sp36)) :=
  propLogic56 _ _ _ fact772 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact774 : ¬(SecondCountableTopology (sp36)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact775 : BaireSpace (sp52) :=
  propLogic54 _ _ _ Shared02.fact273 fact507 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact776 : BaireSpace (sp36) :=
  propLogic55 _ _ _ Shared01.fact108 fact775 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact777 : T0Space (sp52) :=
  propLogic54 _ _ _ Shared02.fact262 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact778 : T0Space (sp36) :=
  propLogic55 _ _ _ Shared01.fact130 fact777 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp52)))
private theorem fact779 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic56 _ _ _ fact629 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact780 : ¬(T1Space (sp54)) :=
  propLogic49 _ _ _ Shared02.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact781 : ¬(T1Space (sp26)) :=
  propLogic56 _ _ _ fact780 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact782 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic49 _ _ _ Shared02.fact194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact783 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic56 _ _ _ fact782 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact784 : ¬(T2Space (sp54)) :=
  propLogic49 _ _ _ Shared02.fact202 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact785 : ¬(T2Space (sp26)) :=
  propLogic56 _ _ _ fact784 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact786 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic56 _ _ _ fact634 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact787 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic56 _ _ _ fact636 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact788 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic56 _ _ _ fact638 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact789 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic56 _ _ _ fact640 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact790 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic55 _ _ _ Shared02.fact283 fact642 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact791 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic56 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact792 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic56 _ _ _ fact646 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact793 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic55 _ _ _ Shared02.fact276 fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact794 : CompactSpace (sp26) :=
  propLogic55 _ _ _ Shared02.fact275 fact650 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact795 : LocallyCompactSpace (sp26) :=
  propLogic55 _ _ _ Shared02.fact269 fact652 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact796 : ¬(PrespectralSpace (sp26)) :=
  propLogic57 _ _ _ Shared02.fact266 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact797 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic55 _ _ _ Shared02.fact274 fact713 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact798 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic57 _ _ _ Shared02.fact282 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact799 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic49 _ _ _ Shared02.fact204 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact800 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic56 _ _ _ fact799 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact801 : ¬(Finite (sp54)) :=
  propLogic49 _ _ _ Shared02.fact192 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact802 : ¬(Finite (sp26)) :=
  propLogic56 _ _ _ fact801 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact803 : ¬(Countable (sp26)) :=
  propLogic56 _ _ _ fact660 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact804 : ¬(FirstCountableTopology (sp26)) :=
  propLogic56 _ _ _ fact662 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact805 : ¬(SecondCountableTopology (sp26)) :=
  propLogic56 _ _ _ fact664 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact806 : BaireSpace (sp26) :=
  propLogic55 _ _ _ Shared02.fact273 fact666 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact807 : T0Space (sp26) :=
  propLogic55 _ _ _ Shared02.fact262 fact668 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact808 : CompactSpace (sp52) :=
  propLogic54 _ _ _ Shared02.fact275 fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact809 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic43 _ _ _ Shared02.fact282 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact810 : ¬(Finite (sp52)) :=
  propLogic41 _ _ _ fact735 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact811 : ¬(Countable (sp52)) :=
  propLogic41 _ _ _ fact151 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact812 : ¬(SecondCountableTopology (sp52)) :=
  propLogic41 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact813 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic56 _ _ _ fact629 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact814 : ¬(T1Space (sp39)) :=
  propLogic56 _ _ _ fact780 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact815 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic56 _ _ _ fact782 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact816 : ¬(T2Space (sp39)) :=
  propLogic56 _ _ _ fact784 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact817 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic56 _ _ _ fact634 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact818 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic56 _ _ _ fact636 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact819 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic56 _ _ _ fact638 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact820 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic56 _ _ _ fact640 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact821 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic55 _ _ _ Shared01.fact127 fact642 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact822 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic56 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact823 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic56 _ _ _ fact646 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact824 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic55 _ _ _ Shared01.fact120 fact648 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact825 : ¬(CompactSpace (sp39)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact826 : LocallyCompactSpace (sp39) :=
  propLogic55 _ _ _ Shared01.fact119 fact652 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact827 : PrespectralSpace (sp39) :=
  propLogic55 _ _ _ Shared01.fact116 fact654 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact828 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic55 _ _ _ Shared01.fact113 fact713 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact829 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact830 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic56 _ _ _ fact799 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact831 : ¬(Finite (sp39)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact832 : ¬(Countable (sp39)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact833 : ¬(FirstCountableTopology (sp39)) :=
  propLogic56 _ _ _ fact662 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact834 : ¬(SecondCountableTopology (sp39)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact835 : BaireSpace (sp39) :=
  propLogic55 _ _ _ Shared01.fact108 fact666 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact836 : T0Space (sp39) :=
  propLogic55 _ _ _ Shared01.fact130 fact668 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact837 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic41 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact838 : ¬(T1Space (sp64)) :=
  propLogic41 _ _ _ fact732 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact839 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic41 _ _ _ fact736 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact840 : ¬(T2Space (sp64)) :=
  propLogic41 _ _ _ fact739 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact841 : TopologyByExample.DSpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact123 fact525 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact842 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact132 fact529 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact843 : TopologyByExample.SoberSpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact129 fact528 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact844 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic41 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact845 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact127 fact8 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact846 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic41 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact847 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic41 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact848 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact120 fact18 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact849 : ¬(CompactSpace (sp64)) :=
  propLogic43 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact850 : LocallyCompactSpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact119 fact17 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact851 : PrespectralSpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact116 fact16 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact852 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact113 fact177 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact853 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic43 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact854 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic41 _ _ _ fact767 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact855 : ¬(Finite (sp64)) :=
  propLogic43 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact856 : ¬(Countable (sp64)) :=
  propLogic43 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact857 : ¬(FirstCountableTopology (sp64)) :=
  propLogic41 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact858 : ¬(SecondCountableTopology (sp64)) :=
  propLogic43 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact859 : BaireSpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact108 fact507 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact860 : T0Space (sp64) :=
  propLogic54 _ _ _ Shared01.fact130 fact38 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact861 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic56 _ _ _ fact629 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact862 : ¬(T1Space (sp13)) :=
  propLogic57 _ _ _ fact241 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact863 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic57 _ _ _ fact243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact864 : ¬(T2Space (sp13)) :=
  propLogic57 _ _ _ fact245 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact865 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic56 _ _ _ fact634 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact866 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic56 _ _ _ fact636 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact867 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic56 _ _ _ fact638 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact868 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic56 _ _ _ fact640 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact869 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic55 _ _ _ fact251 fact642 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact870 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic56 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact871 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic56 _ _ _ fact646 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact872 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic55 _ _ _ fact255 fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact873 : CompactSpace (sp13) :=
  propLogic55 _ _ _ fact257 fact650 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact874 : LocallyCompactSpace (sp13) :=
  propLogic55 _ _ _ fact259 fact652 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact875 : PrespectralSpace (sp13) :=
  propLogic55 _ _ _ fact261 fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact876 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic55 _ _ _ fact263 fact713 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact877 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic57 _ _ _ fact265 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact878 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic57 _ _ _ fact267 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact879 : ¬(Finite (sp13)) :=
  propLogic57 _ _ _ fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact880 : ¬(Countable (sp13)) :=
  propLogic57 _ _ _ fact271 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact881 : ¬(FirstCountableTopology (sp13)) :=
  propLogic56 _ _ _ fact662 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact882 : ¬(SecondCountableTopology (sp13)) :=
  propLogic57 _ _ _ fact274 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact883 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact34 Shared01.fact168 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact884 : BaireSpace (sp13) :=
  propLogic55 _ _ _ fact883 fact666 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact885 : T0Space (sp13) :=
  propLogic55 _ _ _ fact277 fact668 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact886 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic51 _ _ _ fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact887 : ¬(T1Space (sp43)) :=
  propLogic49 _ _ _ fact241 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact888 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic49 _ _ _ fact243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact889 : ¬(T2Space (sp43)) :=
  propLogic49 _ _ _ fact245 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact890 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
private theorem fact891 : TopologyByExample.DSpace (sp43) :=
  propLogic58 _ _ _ fact890 fact525 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact892 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact58 Shared01.fact190 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact893 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic58 _ _ _ fact892 fact529 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact894 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact55 Shared01.fact187 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact895 : TopologyByExample.SoberSpace (sp43) :=
  propLogic58 _ _ _ fact894 fact528 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact896 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic51 _ _ _ fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact897 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic58 _ _ _ fact251 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact898 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic51 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact899 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic51 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact900 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic58 _ _ _ fact255 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact901 : CompactSpace (sp43) :=
  propLogic58 _ _ _ fact257 fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact902 : LocallyCompactSpace (sp43) :=
  propLogic58 _ _ _ fact259 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact903 : PrespectralSpace (sp43) :=
  propLogic58 _ _ _ fact261 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact904 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic58 _ _ _ fact263 fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact905 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic49 _ _ _ fact265 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact906 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic49 _ _ _ fact267 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact907 : ¬(Finite (sp43)) :=
  propLogic49 _ _ _ fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact908 : ¬(Countable (sp43)) :=
  propLogic49 _ _ _ fact271 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact909 : ¬(FirstCountableTopology (sp43)) :=
  propLogic51 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact910 : ¬(SecondCountableTopology (sp43)) :=
  propLogic49 _ _ _ fact274 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact911 : BaireSpace (sp43) :=
  propLogic58 _ _ _ fact883 fact507 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact912 : T0Space (sp43) :=
  propLogic58 _ _ _ fact277 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact913 : TopologicalSpace.NoetherianSpace (sp54) :=
  propLogic58 _ _ _ Shared02.fact184 fact15 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact914 : ¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ Shared00.fact264 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact915 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic43 _ _ _ fact914 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact916 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ Shared00.fact282 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact917 : ¬(T1Space (sp2)) :=
  propLogic43 _ _ _ fact916 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact918 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ Shared00.fact279 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic43 _ _ _ fact918 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact920 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ Shared00.fact283 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact921 : ¬(T2Space (sp2)) :=
  propLogic43 _ _ _ fact920 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact922 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact191 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact923 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic41 _ _ _ fact922 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact924 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact925 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic41 _ _ _ fact924 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact926 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact927 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic41 _ _ _ fact926 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact928 : ¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ Shared00.fact265 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact929 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic43 _ _ _ fact928 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact930 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic54 _ _ _ Shared01.fact127 Shared00.fact280 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact931 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic54 _ _ _ Shared02.fact195 fact470 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact932 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic54 _ _ _ fact930 fact931 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact933 : ¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ Shared00.fact267 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact934 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic43 _ _ _ fact933 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact935 : ¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ Shared00.fact266 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact936 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic43 _ _ _ fact935 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact937 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic54 _ _ _ Shared01.fact120 Shared00.fact274 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact938 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic54 _ _ _ Shared02.fact189 fact479 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact939 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic54 _ _ _ fact937 fact938 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact940 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact941 : ¬(CompactSpace (sp2)) :=
  propLogic43 _ _ _ fact940 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact942 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic54 _ _ _ Shared01.fact119 Shared00.fact273 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact943 : LocallyCompactSpace (sp33) :=
  propLogic54 _ _ _ Shared02.fact188 fact485 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact944 : LocallyCompactSpace (sp2) :=
  propLogic54 _ _ _ fact942 fact943 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact945 : ¬(PrespectralSpace (sp33)) :=
  propLogic41 _ _ _ fact488 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact946 : ¬(PrespectralSpace (sp2)) :=
  propLogic41 _ _ _ fact945 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact947 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic41 _ _ _ fact491 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact948 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic41 _ _ _ fact947 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact950 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic43 _ _ _ fact949 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact951 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ Shared00.fact286 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact952 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ fact951 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact953 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact954 : ¬(Finite (sp2)) :=
  propLogic43 _ _ _ fact953 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact955 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact956 : ¬(Countable (sp2)) :=
  propLogic43 _ _ _ fact955 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact957 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic54 _ _ _ Shared01.fact124 Shared00.fact278 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact958 : FirstCountableTopology (sp61) :=
  propLogic1 _ _ _ Shared02.fact219 Shared02.fact277 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact959 : FirstCountableTopology (sp33) :=
  propLogic54 _ _ _ Shared02.fact193 fact958 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact960 : FirstCountableTopology (sp2) :=
  propLogic54 _ _ _ fact957 fact959 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact961 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact962 : ¬(SecondCountableTopology (sp2)) :=
  propLogic43 _ _ _ fact961 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact963 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic54 _ _ _ Shared01.fact108 Shared00.fact268 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact964 : BaireSpace (sp33) :=
  propLogic54 _ _ _ Shared02.fact182 fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact965 : BaireSpace (sp2) :=
  propLogic54 _ _ _ fact963 fact964 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact966 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic54 _ _ _ Shared01.fact130 Shared00.fact263 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact967 : T0Space (sp33) :=
  propLogic54 _ _ _ Shared02.fact197 fact512 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact968 : T0Space (sp2) :=
  propLogic54 _ _ _ fact966 fact967 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact969 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic56 _ _ _ fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact970 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic56 _ _ _ fact969 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact971 : ¬(T1Space (sp30)) :=
  propLogic56 _ _ _ fact516 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact972 : ¬(T1Space (sp15)) :=
  propLogic56 _ _ _ fact971 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact973 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic56 _ _ _ fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact974 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic56 _ _ _ fact973 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact975 : ¬(T2Space (sp30)) :=
  propLogic56 _ _ _ fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact976 : ¬(T2Space (sp15)) :=
  propLogic56 _ _ _ fact975 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact977 : TopologyByExample.DSpace (sp30) :=
  propLogic55 _ _ _ Shared00.fact275 fact469 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact978 : TopologyByExample.DSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact123 fact977 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact979 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic55 _ _ _ Shared00.fact285 fact531 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact980 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact132 fact979 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact981 : TopologyByExample.SoberSpace (sp30) :=
  propLogic55 _ _ _ Shared00.fact281 fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact982 : TopologyByExample.SoberSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact129 fact981 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact983 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic56 _ _ _ fact464 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact984 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic56 _ _ _ fact983 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact985 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic55 _ _ _ Shared00.fact280 fact470 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact986 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact127 fact985 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact987 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic56 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact988 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic56 _ _ _ fact987 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact989 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic57 _ _ _ Shared00.fact266 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact990 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic56 _ _ _ fact989 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact991 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic55 _ _ _ Shared00.fact274 fact479 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact992 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact120 fact991 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact993 : ¬(CompactSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact994 : LocallyCompactSpace (sp30) :=
  propLogic55 _ _ _ Shared00.fact273 fact485 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact995 : LocallyCompactSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact119 fact994 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact996 : ¬(PrespectralSpace (sp30)) :=
  propLogic56 _ _ _ fact488 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact997 : ¬(PrespectralSpace (sp15)) :=
  propLogic56 _ _ _ fact996 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact998 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic56 _ _ _ fact491 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact999 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic56 _ _ _ fact998 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1000 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1001 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic56 _ _ _ fact546 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic56 _ _ _ fact1001 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1003 : ¬(Finite (sp15)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1004 : ¬(Countable (sp15)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1005 : FirstCountableTopology (sp30) :=
  propLogic55 _ _ _ Shared00.fact278 fact958 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1006 : FirstCountableTopology (sp15) :=
  propLogic55 _ _ _ Shared01.fact124 fact1005 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1007 : ¬(SecondCountableTopology (sp15)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1008 : BaireSpace (sp30) :=
  propLogic55 _ _ _ Shared00.fact268 fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1009 : BaireSpace (sp15) :=
  propLogic55 _ _ _ Shared01.fact108 fact1008 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1010 : T0Space (sp30) :=
  propLogic55 _ _ _ Shared00.fact263 fact512 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1011 : T0Space (sp15) :=
  propLogic55 _ _ _ Shared01.fact130 fact1010 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1012 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic41 _ _ _ fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1013 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic56 _ _ _ fact1012 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1014 : ¬(T1Space (sp33)) :=
  propLogic43 _ _ _ Shared02.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1015 : ¬(T1Space (sp19)) :=
  propLogic56 _ _ _ fact1014 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1016 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic56 _ _ _ fact1016 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1018 : ¬(T2Space (sp33)) :=
  propLogic43 _ _ _ Shared02.fact202 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1019 : ¬(T2Space (sp19)) :=
  propLogic56 _ _ _ fact1018 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1020 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic56 _ _ _ fact922 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1021 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic56 _ _ _ fact924 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1022 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic56 _ _ _ fact926 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1023 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic41 _ _ _ fact464 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1024 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic56 _ _ _ fact1023 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1025 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic55 _ _ _ Shared01.fact127 fact931 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1026 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic41 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1027 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic56 _ _ _ fact1026 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1028 : TopologyByExample.CSpace (sp33) :=
  propLogic54 _ _ _ Shared02.fact183 fact468 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1029 : TopologyByExample.CSpace (sp19) :=
  propLogic55 _ _ _ Shared01.fact109 fact1028 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1030 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic55 _ _ _ Shared01.fact120 fact938 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1031 : ¬(CompactSpace (sp19)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1032 : LocallyCompactSpace (sp19) :=
  propLogic55 _ _ _ Shared01.fact119 fact943 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1033 : ¬(PrespectralSpace (sp19)) :=
  propLogic56 _ _ _ fact945 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1034 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic56 _ _ _ fact947 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1035 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1036 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact204 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1037 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic56 _ _ _ fact1036 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1038 : ¬(Finite (sp19)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1039 : ¬(Countable (sp19)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1040 : FirstCountableTopology (sp19) :=
  propLogic55 _ _ _ Shared01.fact124 fact959 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1041 : ¬(SecondCountableTopology (sp19)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1042 : BaireSpace (sp19) :=
  propLogic55 _ _ _ Shared01.fact108 fact964 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1043 : T0Space (sp19) :=
  propLogic55 _ _ _ Shared01.fact130 fact967 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact1044 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic56 _ _ _ fact449 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1045 : ¬(T1Space (sp49)) :=
  propLogic56 _ _ _ fact516 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1046 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic56 _ _ _ fact519 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1047 : ¬(T2Space (sp49)) :=
  propLogic56 _ _ _ fact522 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1048 : TopologyByExample.DSpace (sp49) :=
  propLogic55 _ _ _ Shared01.fact123 fact469 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1049 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic55 _ _ _ Shared01.fact132 fact531 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1050 : TopologyByExample.SoberSpace (sp49) :=
  propLogic55 _ _ _ Shared01.fact129 fact530 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1051 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic56 _ _ _ fact464 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1052 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic55 _ _ _ Shared01.fact127 fact470 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1053 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic56 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1054 : TopologyByExample.CSpace (sp49) :=
  propLogic55 _ _ _ Shared01.fact109 fact468 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1055 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic55 _ _ _ Shared01.fact120 fact479 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1056 : ¬(CompactSpace (sp49)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1057 : LocallyCompactSpace (sp49) :=
  propLogic55 _ _ _ Shared01.fact119 fact485 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1058 : ¬(PrespectralSpace (sp49)) :=
  propLogic56 _ _ _ fact488 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1059 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic56 _ _ _ fact491 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1060 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1061 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic56 _ _ _ fact546 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1062 : ¬(Finite (sp49)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1063 : ¬(Countable (sp49)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1064 : FirstCountableTopology (sp49) :=
  propLogic55 _ _ _ Shared01.fact124 fact958 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1065 : ¬(SecondCountableTopology (sp49)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1066 : BaireSpace (sp49) :=
  propLogic55 _ _ _ Shared01.fact108 fact508 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1067 : T0Space (sp49) :=
  propLogic55 _ _ _ Shared01.fact130 fact512 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp61)))
private theorem fact1068 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic41 _ _ _ fact969 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1069 : ¬(T1Space (sp3)) :=
  propLogic43 _ _ _ fact241 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1070 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic43 _ _ _ fact243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1071 : ¬(T2Space (sp3)) :=
  propLogic43 _ _ _ fact245 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1072 : TopologyByExample.DSpace (sp3) :=
  propLogic54 _ _ _ fact890 fact977 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1073 : TopologyByExample.WellFilteredSpace (sp3) :=
  propLogic54 _ _ _ fact892 fact979 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1074 : TopologyByExample.SoberSpace (sp3) :=
  propLogic54 _ _ _ fact894 fact981 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1075 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic41 _ _ _ fact983 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1076 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic54 _ _ _ fact251 fact985 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1077 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic41 _ _ _ fact987 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1078 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic41 _ _ _ fact989 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1079 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic54 _ _ _ fact255 fact991 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1080 : CompactSpace (sp30) :=
  propLogic55 _ _ _ Shared00.fact271 fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1081 : CompactSpace (sp3) :=
  propLogic54 _ _ _ fact257 fact1080 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1082 : LocallyCompactSpace (sp3) :=
  propLogic54 _ _ _ fact259 fact994 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1083 : ¬(PrespectralSpace (sp3)) :=
  propLogic41 _ _ _ fact996 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1084 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic41 _ _ _ fact998 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1085 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic43 _ _ _ fact265 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1086 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ fact267 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1087 : ¬(Finite (sp3)) :=
  propLogic43 _ _ _ fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1088 : ¬(Countable (sp3)) :=
  propLogic43 _ _ _ fact271 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1089 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact46 Shared01.fact178 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact1090 : FirstCountableTopology (sp3) :=
  propLogic54 _ _ _ fact1089 fact1005 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1091 : ¬(SecondCountableTopology (sp3)) :=
  propLogic43 _ _ _ fact274 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1092 : BaireSpace (sp3) :=
  propLogic54 _ _ _ fact883 fact1008 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1093 : T0Space (sp3) :=
  propLogic54 _ _ _ fact277 fact1010 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp30)))
private theorem fact1094 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic57 _ _ _ Shared02.fact278 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1095 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2311 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2312 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2311
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2312
  have _h2310 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2311
    let h_nonempty := h2312
    exact (inferInstance))
  have _h2313 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1096 : ¬(T1Space (sp24)) :=
  propLogic56 _ _ _ fact1095 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1097 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2319 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2320 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2319
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2320
  have _h2318 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2319
    let h_nonempty := h2320
    exact (inferInstance))
  have _h2321 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1098 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic56 _ _ _ fact1097 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1099 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2327 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2328 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2327
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2328
  have _h2326 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2327
    let h_nonempty := h2328
    exact (inferInstance))
  have _h2329 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1100 : ¬(T2Space (sp24)) :=
  propLogic56 _ _ _ fact1099 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1101 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2335 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2336 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2335
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2336
  have _h2334 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2335
    let h_nonempty := h2336
    exact (inferInstance))
  have _h2337 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1102 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic56 _ _ _ fact1101 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1103 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2343 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2344 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2343
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2344
  have _h2342 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2343
    let h_nonempty := h2344
    exact (inferInstance))
  have _h2345 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1104 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic56 _ _ _ fact1103 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1105 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2351 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2352 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2351
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2352
  have _h2350 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2351
    let h_nonempty := h2352
    exact (inferInstance))
  have _h2353 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1106 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic56 _ _ _ fact1105 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1107 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic57 _ _ _ Shared02.fact265 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1108 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2361 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2362 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2361
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2362
  have _h2360 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2361
    let h_nonempty := h2362
    exact (inferInstance))
  have _h2363 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1109 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic56 _ _ _ fact1108 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1110 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic57 _ _ _ Shared02.fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1111 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact22 Shared03.fact185 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1112 : TopologyByExample.CSpace (sp24) :=
  propLogic55 _ _ _ Shared02.fact268 fact1111 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1113 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1114 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic55 _ _ _ Shared02.fact276 fact1113 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1115 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact25 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1116 : CompactSpace (sp24) :=
  propLogic55 _ _ _ Shared02.fact275 fact1115 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1117 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared03.fact189 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1118 : LocallyCompactSpace (sp24) :=
  propLogic55 _ _ _ Shared02.fact269 fact1117 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1119 : ¬(PrespectralSpace (sp24)) :=
  propLogic57 _ _ _ Shared02.fact266 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1120 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2389 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2390 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2389
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2390
  have _h2388 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2389
    let h_nonempty := h2390
    exact (inferInstance))
  have _h2391 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ _ _ Shared03.fact186 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1121 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic56 _ _ _ fact1120 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1122 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2397 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2398 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2397
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2398
  have _h2396 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2397
    let h_nonempty := h2398
    exact (inferInstance))
  have _h2399 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ Shared03.fact196 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1123 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic56 _ _ _ fact1122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1124 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2405 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2406 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2405
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2406
  have _h2404 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2405
    let h_nonempty := h2406
    exact (inferInstance))
  have _h2407 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1125 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic56 _ _ _ fact1124 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1126 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2413 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2414 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2413
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2414
  have _h2412 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2413
    let h_nonempty := h2414
    exact (inferInstance))
  have _h2415 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact40 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1127 : ¬(Finite (sp24)) :=
  propLogic56 _ _ _ fact1126 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1128 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h2421 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2422 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2421
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2422
  have _h2420 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2421
    let h_nonempty := h2422
    exact (inferInstance))
  have _h2423 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ Shared00.fact36 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1129 : ¬(Countable (sp24)) :=
  propLogic56 _ _ _ fact1128 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1130 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact41 Shared03.fact194 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1131 : FirstCountableTopology (sp24) :=
  propLogic55 _ _ _ Shared02.fact277 fact1130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1132 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2432 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1133 : ¬(SecondCountableTopology (sp24)) :=
  propLogic56 _ _ _ fact1132 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1134 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have h2438 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2439 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2438
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2439
  have _h2437 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2438
    let h_nonempty := h2439
    exact (inferInstance))
  have _h2440 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic64 _ _ _ _ _ _ _ Shared00.fact21 Shared03.fact189 Shared03.fact204 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1135 : BaireSpace (sp24) :=
  propLogic55 _ _ _ Shared02.fact273 fact1134 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1136 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1137 : T0Space (sp24) :=
  propLogic55 _ _ _ Shared02.fact262 fact1136 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1138 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic41 _ _ _ fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1139 : ¬(T1Space (sp22)) :=
  propLogic43 _ _ _ fact241 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1140 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic43 _ _ _ fact243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1141 : ¬(T2Space (sp22)) :=
  propLogic43 _ _ _ fact245 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1142 : TopologyByExample.DSpace (sp22) :=
  propLogic54 _ _ _ fact890 fact469 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1143 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic54 _ _ _ fact892 fact531 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1144 : TopologyByExample.SoberSpace (sp22) :=
  propLogic54 _ _ _ fact894 fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1145 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic41 _ _ _ fact464 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1146 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic54 _ _ _ fact251 fact470 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1147 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic41 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1148 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic77 _ _ _ Shared03.fact35 Shared01.fact169 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact1149 : TopologyByExample.CSpace (sp22) :=
  propLogic54 _ _ _ fact1148 fact468 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1150 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic54 _ _ _ fact255 fact479 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1151 : CompactSpace (sp22) :=
  propLogic54 _ _ _ fact257 fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1152 : LocallyCompactSpace (sp22) :=
  propLogic54 _ _ _ fact259 fact485 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1153 : ¬(PrespectralSpace (sp22)) :=
  propLogic41 _ _ _ fact488 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1154 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic41 _ _ _ fact491 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1155 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic43 _ _ _ fact265 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1156 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic43 _ _ _ fact267 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1157 : ¬(Finite (sp22)) :=
  propLogic43 _ _ _ fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1158 : ¬(Countable (sp22)) :=
  propLogic43 _ _ _ fact271 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1159 : FirstCountableTopology (sp22) :=
  propLogic54 _ _ _ fact1089 fact958 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1160 : ¬(SecondCountableTopology (sp22)) :=
  propLogic43 _ _ _ fact274 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1161 : BaireSpace (sp22) :=
  propLogic54 _ _ _ fact883 fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1162 : T0Space (sp22) :=
  propLogic54 _ _ _ fact277 fact512 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp61)))
private theorem fact1163 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic43 _ _ _ fact686 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1164 : ¬(T1Space (sp10)) :=
  propLogic43 _ _ _ fact688 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1165 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic43 _ _ _ fact690 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1166 : ¬(T2Space (sp10)) :=
  propLogic43 _ _ _ fact692 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1167 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact191 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1168 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic41 _ _ _ fact1167 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1169 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1170 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic41 _ _ _ fact1169 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1171 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1172 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic41 _ _ _ fact1171 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1173 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic43 _ _ _ fact697 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1174 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared00.fact280 Shared02.fact195 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1175 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic54 _ _ _ fact699 fact1174 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1176 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic43 _ _ _ fact701 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1177 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ Shared00.fact266 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1178 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic41 _ _ _ fact1177 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1179 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared00.fact274 Shared02.fact189 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1180 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic54 _ _ _ fact704 fact1179 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1181 : ¬(CompactSpace (sp10)) :=
  propLogic43 _ _ _ fact706 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1182 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared00.fact273 Shared02.fact188 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1183 : LocallyCompactSpace (sp10) :=
  propLogic54 _ _ _ fact708 fact1182 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1184 : ¬(PrespectralSpace (sp10)) :=
  propLogic43 _ _ _ fact710 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1185 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared00.fact270 Shared02.fact185 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1186 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic54 _ _ _ fact712 fact1185 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1187 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic43 _ _ _ fact715 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1188 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic43 _ _ _ fact717 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1189 : ¬(Finite (sp10)) :=
  propLogic43 _ _ _ fact719 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1190 : ¬(Countable (sp10)) :=
  propLogic43 _ _ _ fact721 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1191 : FirstCountableTopology (sp65) :=
  propLogic54 _ _ _ Shared01.fact124 Shared02.fact277 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1192 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared00.fact278 Shared02.fact193 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1193 : FirstCountableTopology (sp10) :=
  propLogic54 _ _ _ fact1191 fact1192 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1194 : ¬(SecondCountableTopology (sp10)) :=
  propLogic43 _ _ _ fact724 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1195 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared00.fact268 Shared02.fact182 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1196 : BaireSpace (sp10) :=
  propLogic54 _ _ _ fact726 fact1195 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1197 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared00.fact263 Shared02.fact197 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1198 : T0Space (sp10) :=
  propLogic54 _ _ _ fact728 fact1197 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1199 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic41 _ _ _ Shared00.fact264 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1200 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic56 _ _ _ fact1199 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1201 : ¬(T1Space (sp53)) :=
  propLogic41 _ _ _ Shared00.fact282 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1202 : ¬(T1Space (sp38)) :=
  propLogic56 _ _ _ fact1201 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1203 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic41 _ _ _ Shared00.fact279 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1204 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic56 _ _ _ fact1203 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1205 : ¬(T2Space (sp53)) :=
  propLogic41 _ _ _ Shared00.fact283 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1206 : ¬(T2Space (sp38)) :=
  propLogic56 _ _ _ fact1205 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1207 : TopologyByExample.DSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact270 Shared00.fact275 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1208 : TopologyByExample.DSpace (sp38) :=
  propLogic55 _ _ _ Shared01.fact123 fact1207 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1209 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact272 Shared00.fact285 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1210 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic55 _ _ _ Shared01.fact132 fact1209 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1211 : TopologyByExample.SoberSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact271 Shared00.fact281 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1212 : TopologyByExample.SoberSpace (sp38) :=
  propLogic55 _ _ _ Shared01.fact129 fact1211 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1213 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic41 _ _ _ Shared00.fact265 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1214 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic56 _ _ _ fact1213 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1215 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact283 Shared00.fact280 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1216 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic55 _ _ _ Shared01.fact127 fact1215 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1217 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic41 _ _ _ Shared00.fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1218 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic56 _ _ _ fact1217 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1219 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic41 _ _ _ Shared00.fact266 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1220 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic56 _ _ _ fact1219 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1221 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact276 Shared00.fact274 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1222 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic55 _ _ _ Shared01.fact120 fact1221 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1223 : ¬(CompactSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1224 : LocallyCompactSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact269 Shared00.fact273 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1225 : LocallyCompactSpace (sp38) :=
  propLogic55 _ _ _ Shared01.fact119 fact1224 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1226 : ¬(PrespectralSpace (sp53)) :=
  propLogic43 _ _ _ Shared02.fact266 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1227 : ¬(PrespectralSpace (sp38)) :=
  propLogic56 _ _ _ fact1226 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1228 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact274 Shared00.fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1229 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic55 _ _ _ Shared01.fact113 fact1228 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1230 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1231 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic41 _ _ _ Shared00.fact286 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1232 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic56 _ _ _ fact1231 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1233 : ¬(Finite (sp38)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1234 : ¬(Countable (sp38)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1235 : FirstCountableTopology (sp53) :=
  propLogic54 _ _ _ Shared02.fact277 Shared00.fact278 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1236 : FirstCountableTopology (sp38) :=
  propLogic55 _ _ _ Shared01.fact124 fact1235 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1237 : ¬(SecondCountableTopology (sp38)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1238 : BaireSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact273 Shared00.fact268 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1239 : BaireSpace (sp38) :=
  propLogic55 _ _ _ Shared01.fact108 fact1238 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1240 : T0Space (sp53) :=
  propLogic54 _ _ _ Shared02.fact262 Shared00.fact263 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1241 : T0Space (sp38) :=
  propLogic55 _ _ _ Shared01.fact130 fact1240 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact1242 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic43 _ _ _ Shared02.fact278 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic56 _ _ _ fact1242 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1244 : ¬(T1Space (sp55)) :=
  propLogic41 _ _ _ Shared02.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(T1Space (sp42)) :=
  propLogic56 _ _ _ fact1244 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1246 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic41 _ _ _ Shared02.fact194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic56 _ _ _ fact1246 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1248 : ¬(T2Space (sp55)) :=
  propLogic41 _ _ _ Shared02.fact202 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : ¬(T2Space (sp42)) :=
  propLogic56 _ _ _ fact1248 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1250 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic41 _ _ _ Shared02.fact191 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic56 _ _ _ fact1250 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1252 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic41 _ _ _ Shared02.fact198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1253 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic56 _ _ _ fact1252 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1254 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic41 _ _ _ Shared02.fact199 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1255 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic56 _ _ _ fact1254 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1256 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic43 _ _ _ Shared02.fact265 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic56 _ _ _ fact1256 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1258 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic54 _ _ _ Shared02.fact283 Shared02.fact195 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic55 _ _ _ Shared01.fact127 fact1258 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1260 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic43 _ _ _ Shared02.fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1261 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic56 _ _ _ fact1260 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1262 : TopologyByExample.CSpace (sp55) :=
  propLogic54 _ _ _ Shared02.fact268 Shared02.fact183 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : TopologyByExample.CSpace (sp42) :=
  propLogic55 _ _ _ Shared01.fact109 fact1262 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1264 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic54 _ _ _ Shared02.fact276 Shared02.fact189 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1265 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic55 _ _ _ Shared01.fact120 fact1264 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1266 : ¬(CompactSpace (sp42)) :=
  propLogic57 _ _ _ Shared01.fact115 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1267 : LocallyCompactSpace (sp55) :=
  propLogic54 _ _ _ Shared02.fact269 Shared02.fact188 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1268 : LocallyCompactSpace (sp42) :=
  propLogic55 _ _ _ Shared01.fact119 fact1267 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1269 : ¬(PrespectralSpace (sp55)) :=
  propLogic43 _ _ _ Shared02.fact266 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1270 : ¬(PrespectralSpace (sp42)) :=
  propLogic56 _ _ _ fact1269 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1271 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic54 _ _ _ Shared02.fact274 Shared02.fact185 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1272 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic55 _ _ _ Shared01.fact113 fact1271 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1273 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1274 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic41 _ _ _ Shared02.fact204 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic56 _ _ _ fact1274 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1276 : ¬(Finite (sp42)) :=
  propLogic57 _ _ _ Shared01.fact114 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1277 : ¬(Countable (sp42)) :=
  propLogic57 _ _ _ Shared01.fact121 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1278 : FirstCountableTopology (sp55) :=
  propLogic54 _ _ _ Shared02.fact277 Shared02.fact193 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1279 : FirstCountableTopology (sp42) :=
  propLogic55 _ _ _ Shared01.fact124 fact1278 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1280 : ¬(SecondCountableTopology (sp42)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1281 : BaireSpace (sp55) :=
  propLogic54 _ _ _ Shared02.fact273 Shared02.fact182 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1282 : BaireSpace (sp42) :=
  propLogic55 _ _ _ Shared01.fact108 fact1281 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1283 : T0Space (sp55) :=
  propLogic54 _ _ _ Shared02.fact262 Shared02.fact197 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1284 : T0Space (sp42) :=
  propLogic55 _ _ _ Shared01.fact130 fact1283 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1285 : TopologyByExample.DSpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact123 Shared02.fact270 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1286 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact132 Shared02.fact272 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1287 : TopologyByExample.SoberSpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact129 Shared02.fact271 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1288 : TopologyByExample.CSpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact109 Shared02.fact268 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1289 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic41 _ _ _ fact1199 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1290 : ¬(T1Space (sp12)) :=
  propLogic43 _ _ _ fact241 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1291 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic43 _ _ _ fact243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1292 : ¬(T2Space (sp12)) :=
  propLogic43 _ _ _ fact245 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1293 : TopologyByExample.DSpace (sp12) :=
  propLogic54 _ _ _ fact890 fact1207 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1294 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic54 _ _ _ fact892 fact1209 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1295 : TopologyByExample.SoberSpace (sp12) :=
  propLogic54 _ _ _ fact894 fact1211 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1296 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic41 _ _ _ fact1213 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1297 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic54 _ _ _ fact251 fact1215 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1298 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic41 _ _ _ fact1217 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1299 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic41 _ _ _ fact1219 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1300 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic54 _ _ _ fact255 fact1221 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1301 : CompactSpace (sp53) :=
  propLogic54 _ _ _ Shared02.fact275 Shared00.fact271 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1302 : CompactSpace (sp12) :=
  propLogic54 _ _ _ fact257 fact1301 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1303 : LocallyCompactSpace (sp12) :=
  propLogic54 _ _ _ fact259 fact1224 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1304 : ¬(PrespectralSpace (sp12)) :=
  propLogic41 _ _ _ fact1226 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1305 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic54 _ _ _ fact263 fact1228 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1306 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic43 _ _ _ fact265 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1307 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic43 _ _ _ fact267 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1308 : ¬(Finite (sp12)) :=
  propLogic43 _ _ _ fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1309 : ¬(Countable (sp12)) :=
  propLogic43 _ _ _ fact271 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1310 : FirstCountableTopology (sp12) :=
  propLogic54 _ _ _ fact1089 fact1235 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1311 : ¬(SecondCountableTopology (sp12)) :=
  propLogic43 _ _ _ fact274 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1312 : BaireSpace (sp12) :=
  propLogic54 _ _ _ fact883 fact1238 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1313 : T0Space (sp12) :=
  propLogic54 _ _ _ fact277 fact1240 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp53)))
private theorem fact1314 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic43 _ _ _ Shared02.fact278 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1315 : ¬(T1Space (sp51)) :=
  propLogic41 _ _ _ Shared00.fact46 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1316 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic41 _ _ _ Shared00.fact43 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1317 : ¬(T2Space (sp51)) :=
  propLogic41 _ _ _ Shared00.fact47 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1318 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic41 _ _ _ Shared00.fact37 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1319 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic41 _ _ _ Shared00.fact42 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1320 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic41 _ _ _ Shared00.fact44 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1321 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic43 _ _ _ Shared02.fact265 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1322 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic41 _ _ _ Shared00.fact39 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1323 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic43 _ _ _ Shared02.fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1324 : TopologyByExample.CSpace (sp51) :=
  propLogic54 _ _ _ Shared02.fact268 Shared00.fact22 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1325 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic54 _ _ _ Shared02.fact276 Shared00.fact35 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1326 : CompactSpace (sp51) :=
  propLogic54 _ _ _ Shared02.fact275 Shared00.fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1327 : LocallyCompactSpace (sp51) :=
  propLogic54 _ _ _ Shared02.fact269 Shared00.fact34 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1328 : ¬(PrespectralSpace (sp51)) :=
  propLogic43 _ _ _ Shared02.fact266 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1329 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic54 _ _ _ Shared02.fact274 Shared00.fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic43 _ _ _ Shared02.fact282 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1331 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic41 _ _ _ Shared00.fact48 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1332 : ¬(Finite (sp51)) :=
  propLogic41 _ _ _ Shared00.fact40 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1333 : ¬(Countable (sp51)) :=
  propLogic41 _ _ _ Shared00.fact36 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1334 : FirstCountableTopology (sp51) :=
  propLogic54 _ _ _ Shared02.fact277 Shared00.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1335 : ¬(SecondCountableTopology (sp51)) :=
  propLogic41 _ _ _ Shared00.fact31 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1336 : BaireSpace (sp51) :=
  propLogic54 _ _ _ Shared02.fact273 Shared00.fact21 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1337 : T0Space (sp51) :=
  propLogic54 _ _ _ Shared02.fact262 Shared00.fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1338 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic51 _ _ _ Shared02.fact278 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1339 : ¬(T1Space (sp45)) :=
  propLogic49 _ _ _ fact241 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1340 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic49 _ _ _ fact243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1341 : ¬(T2Space (sp45)) :=
  propLogic49 _ _ _ fact245 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1342 : TopologyByExample.DSpace (sp45) :=
  propLogic58 _ _ _ fact890 Shared02.fact270 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1343 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic58 _ _ _ fact892 Shared02.fact272 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1344 : TopologyByExample.SoberSpace (sp45) :=
  propLogic58 _ _ _ fact894 Shared02.fact271 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1345 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1346 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic58 _ _ _ fact251 Shared02.fact283 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1347 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1348 : TopologyByExample.CSpace (sp45) :=
  propLogic58 _ _ _ fact1148 Shared02.fact268 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1349 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic58 _ _ _ fact255 Shared02.fact276 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1350 : CompactSpace (sp45) :=
  propLogic58 _ _ _ fact257 Shared02.fact275 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1351 : LocallyCompactSpace (sp45) :=
  propLogic58 _ _ _ fact259 Shared02.fact269 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1352 : ¬(PrespectralSpace (sp45)) :=
  propLogic51 _ _ _ Shared02.fact266 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1353 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic58 _ _ _ fact263 Shared02.fact274 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1354 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic49 _ _ _ fact265 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1355 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic49 _ _ _ fact267 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1356 : ¬(Finite (sp45)) :=
  propLogic49 _ _ _ fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1357 : ¬(Countable (sp45)) :=
  propLogic49 _ _ _ fact271 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1358 : FirstCountableTopology (sp45) :=
  propLogic58 _ _ _ fact1089 Shared02.fact277 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1359 : ¬(SecondCountableTopology (sp45)) :=
  propLogic49 _ _ _ fact274 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1360 : BaireSpace (sp45) :=
  propLogic58 _ _ _ fact883 Shared02.fact273 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1361 : T0Space (sp45) :=
  propLogic58 _ _ _ fact277 Shared02.fact262 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1362 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic51 _ _ _ Shared00.fact264 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1363 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic49 _ _ _ fact1362 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1364 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic49 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1365 : ¬(T1Space (sp0)) :=
  propLogic49 _ _ _ fact1364 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1366 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic49 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1367 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic49 _ _ _ fact1366 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1368 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic49 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1369 : ¬(T2Space (sp0)) :=
  propLogic49 _ _ _ fact1368 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1370 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic51 _ _ _ fact922 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1371 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic51 _ _ _ fact924 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1372 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic51 _ _ _ fact926 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1373 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic51 _ _ _ Shared00.fact265 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1374 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic49 _ _ _ fact1373 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1375 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic58 _ _ _ Shared03.fact111 Shared00.fact280 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1376 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic58 _ _ _ fact1375 fact931 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1377 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic51 _ _ _ Shared00.fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1378 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic49 _ _ _ fact1377 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1379 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic51 _ _ _ Shared00.fact266 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1380 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic49 _ _ _ fact1379 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1381 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic58 _ _ _ Shared03.fact98 Shared00.fact274 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1382 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic58 _ _ _ fact1381 fact938 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1383 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic49 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1384 : ¬(CompactSpace (sp0)) :=
  propLogic49 _ _ _ fact1383 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1385 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic58 _ _ _ Shared03.fact97 Shared00.fact273 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1386 : LocallyCompactSpace (sp0) :=
  propLogic58 _ _ _ fact1385 fact943 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1387 : ¬(PrespectralSpace (sp0)) :=
  propLogic51 _ _ _ fact945 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1388 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic51 _ _ _ fact947 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1389 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic49 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1390 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic49 _ _ _ fact1389 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1391 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic49 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic49 _ _ _ fact1391 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1393 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic49 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1394 : ¬(Finite (sp0)) :=
  propLogic49 _ _ _ fact1393 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1395 : ¬(Countable (sp33)) :=
  propLogic41 _ _ _ fact578 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1396 : ¬(Countable (sp0)) :=
  propLogic51 _ _ _ fact1395 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1397 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic58 _ _ _ Shared03.fact102 Shared00.fact278 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1398 : FirstCountableTopology (sp0) :=
  propLogic58 _ _ _ fact1397 fact959 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1399 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic58 _ _ _ Shared03.fact112 Shared00.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1400 : SecondCountableTopology (sp61) :=
  propLogic1 _ _ _ Shared02.fact227 Shared02.fact263 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1401 : SecondCountableTopology (sp33) :=
  propLogic54 _ _ _ Shared02.fact196 fact1400 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1402 : SecondCountableTopology (sp0) :=
  propLogic58 _ _ _ fact1399 fact1401 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1403 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic58 _ _ _ Shared03.fact88 Shared00.fact268 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1404 : BaireSpace (sp0) :=
  propLogic58 _ _ _ fact1403 fact964 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1405 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic58 _ _ _ Shared03.fact115 Shared00.fact263 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1406 : T0Space (sp0) :=
  propLogic58 _ _ _ fact1405 fact967 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp33)))
private theorem fact1407 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic41 _ _ _ fact969 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1408 : ¬(T1Space (sp8)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1409 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1410 : ¬(T2Space (sp8)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1411 : TopologyByExample.DSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact100 fact977 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1412 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact120 fact979 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1413 : TopologyByExample.SoberSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact113 fact981 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1414 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic41 _ _ _ fact983 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1415 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact111 fact985 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1416 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic41 _ _ _ fact987 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1417 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic41 _ _ _ fact989 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1418 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact98 fact991 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1419 : ¬(CompactSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1420 : LocallyCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact97 fact994 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1421 : ¬(PrespectralSpace (sp8)) :=
  propLogic41 _ _ _ fact996 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1422 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic41 _ _ _ fact998 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1423 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1424 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1425 : ¬(Finite (sp8)) :=
  propLogic43 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1426 : ¬(Countable (sp30)) :=
  propLogic56 _ _ _ fact578 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1427 : ¬(Countable (sp8)) :=
  propLogic41 _ _ _ fact1426 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1428 : FirstCountableTopology (sp8) :=
  propLogic54 _ _ _ Shared03.fact102 fact1005 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1429 : SecondCountableTopology (sp30) :=
  propLogic55 _ _ _ Shared00.fact277 fact1400 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1430 : SecondCountableTopology (sp8) :=
  propLogic54 _ _ _ Shared03.fact112 fact1429 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1431 : BaireSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact88 fact1008 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1432 : T0Space (sp8) :=
  propLogic54 _ _ _ Shared03.fact115 fact1010 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1433 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic41 _ _ _ fact1012 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1434 : ¬(T1Space (sp11)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1435 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1436 : ¬(T2Space (sp11)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1437 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic41 _ _ _ fact922 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1438 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic41 _ _ _ fact924 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1439 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic41 _ _ _ fact926 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1440 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic41 _ _ _ fact1023 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1441 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact111 fact931 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1442 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic41 _ _ _ fact1026 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1443 : TopologyByExample.CSpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact90 fact1028 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1444 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact98 fact938 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1445 : ¬(CompactSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1446 : LocallyCompactSpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact97 fact943 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1447 : ¬(PrespectralSpace (sp11)) :=
  propLogic41 _ _ _ fact945 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1448 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic41 _ _ _ fact947 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1449 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1450 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1451 : ¬(Finite (sp11)) :=
  propLogic43 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1452 : ¬(Countable (sp11)) :=
  propLogic41 _ _ _ fact1395 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1453 : FirstCountableTopology (sp11) :=
  propLogic54 _ _ _ Shared03.fact102 fact959 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1454 : SecondCountableTopology (sp11) :=
  propLogic54 _ _ _ Shared03.fact112 fact1401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1455 : BaireSpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact88 fact964 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1456 : T0Space (sp11) :=
  propLogic54 _ _ _ Shared03.fact115 fact967 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp33)))
private theorem fact1457 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic41 _ _ _ fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1458 : ¬(T1Space (sp37)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1459 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1460 : ¬(T2Space (sp37)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1461 : TopologyByExample.DSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact100 fact469 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1462 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact120 fact531 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1463 : TopologyByExample.SoberSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact113 fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1464 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic41 _ _ _ fact464 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1465 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact111 fact470 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1466 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic41 _ _ _ fact473 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1467 : TopologyByExample.CSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact90 fact468 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1468 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact98 fact479 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1469 : ¬(CompactSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1470 : LocallyCompactSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact97 fact485 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1471 : ¬(PrespectralSpace (sp37)) :=
  propLogic41 _ _ _ fact488 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1472 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic41 _ _ _ fact491 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1473 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1474 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic43 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1475 : ¬(Finite (sp37)) :=
  propLogic43 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1476 : ¬(Countable (sp37)) :=
  propLogic41 _ _ _ fact578 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1477 : FirstCountableTopology (sp37) :=
  propLogic54 _ _ _ Shared03.fact102 fact958 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1478 : SecondCountableTopology (sp37) :=
  propLogic54 _ _ _ Shared03.fact112 fact1400 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1479 : BaireSpace (sp37) :=
  propLogic54 _ _ _ Shared03.fact88 fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1480 : T0Space (sp37) :=
  propLogic54 _ _ _ Shared03.fact115 fact512 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1481 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic56 _ _ _ fact1012 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1482 : ¬(T1Space (sp7)) :=
  propLogic56 _ _ _ fact1014 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1483 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic56 _ _ _ fact1016 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1484 : ¬(T2Space (sp7)) :=
  propLogic56 _ _ _ fact1018 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1485 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic56 _ _ _ fact922 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1486 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic56 _ _ _ fact924 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1487 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic56 _ _ _ fact926 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1488 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic56 _ _ _ fact1023 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1489 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic55 _ _ _ Shared00.fact280 fact931 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1490 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic56 _ _ _ fact1026 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1491 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic57 _ _ _ Shared00.fact266 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1492 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic55 _ _ _ Shared00.fact274 fact938 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1493 : CompactSpace (sp33) :=
  propLogic54 _ _ _ Shared02.fact186 fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1494 : CompactSpace (sp7) :=
  propLogic55 _ _ _ Shared00.fact271 fact1493 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1495 : LocallyCompactSpace (sp7) :=
  propLogic55 _ _ _ Shared00.fact273 fact943 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1496 : ¬(PrespectralSpace (sp7)) :=
  propLogic56 _ _ _ fact945 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1497 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic56 _ _ _ fact947 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1498 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic41 _ _ _ fact573 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1499 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic56 _ _ _ fact1498 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1500 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic56 _ _ _ fact1036 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1501 : ¬(Finite (sp33)) :=
  propLogic43 _ _ _ Shared02.fact192 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1502 : ¬(Finite (sp7)) :=
  propLogic56 _ _ _ fact1501 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1503 : ¬(Countable (sp7)) :=
  propLogic56 _ _ _ fact1395 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1504 : FirstCountableTopology (sp7) :=
  propLogic55 _ _ _ Shared00.fact278 fact959 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1505 : SecondCountableTopology (sp7) :=
  propLogic55 _ _ _ Shared00.fact277 fact1401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1506 : BaireSpace (sp7) :=
  propLogic55 _ _ _ Shared00.fact268 fact964 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1507 : T0Space (sp7) :=
  propLogic55 _ _ _ Shared00.fact263 fact967 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp33)))
private theorem fact1508 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic56 _ _ _ fact573 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1509 : ¬(Finite (sp30)) :=
  propLogic56 _ _ _ fact586 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp61)))
private theorem fact1510 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic51 _ _ _ Shared02.fact278 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1511 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic49 _ _ _ fact1510 («conditional_rule.sum-t-d» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1512 : ¬(T1Space (sp60)) :=
  propLogic49 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1513 : ¬(T1Space (sp6)) :=
  propLogic49 _ _ _ fact1512 («conditional_rule.sum-t1» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1514 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic49 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1515 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic49 _ _ _ fact1514 («conditional_rule.sum-kc-space» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1516 : ¬(T2Space (sp60)) :=
  propLogic49 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1517 : ¬(T2Space (sp6)) :=
  propLogic49 _ _ _ fact1516 («conditional_rule.sum-t2» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1518 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic51 _ _ _ fact1167 («conditional_rule.sum-d-space» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1519 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic51 _ _ _ fact1169 («conditional_rule.sum-well-filtered» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1520 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic51 _ _ _ fact1171 («conditional_rule.sum-sober» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1521 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1522 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic49 _ _ _ fact1521 («conditional_rule.sum-alexandrov» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1523 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic58 _ _ _ Shared03.fact111 Shared02.fact283 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1524 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic58 _ _ _ fact1523 fact1174 («conditional_rule.sum-scott» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1525 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1526 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic49 _ _ _ fact1525 («conditional_rule.sum-b-space» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1527 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic51 _ _ _ fact1177 («conditional_rule.sum-c-space» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1528 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic58 _ _ _ Shared03.fact98 Shared02.fact276 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1529 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic58 _ _ _ fact1528 fact1179 («conditional_rule.sum-core-compact» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1530 : ¬(CompactSpace (sp60)) :=
  propLogic49 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1531 : ¬(CompactSpace (sp6)) :=
  propLogic49 _ _ _ fact1530 («conditional_rule.sum-compact» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1532 : LocallyCompactSpace (sp60) :=
  propLogic58 _ _ _ Shared03.fact97 Shared02.fact269 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1533 : LocallyCompactSpace (sp6) :=
  propLogic58 _ _ _ fact1532 fact1182 («conditional_rule.sum-locally-compact» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1534 : ¬(PrespectralSpace (sp60)) :=
  propLogic51 _ _ _ Shared02.fact266 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1535 : ¬(PrespectralSpace (sp6)) :=
  propLogic49 _ _ _ fact1534 («conditional_rule.sum-compact-open-basis» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1536 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic58 _ _ _ Shared03.fact91 Shared02.fact274 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1537 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic58 _ _ _ fact1536 fact1185 («conditional_rule.sum-coherent» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1538 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic49 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1539 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic49 _ _ _ fact1538 («conditional_rule.sum-noetherian» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1540 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic49 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1541 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic49 _ _ _ fact1540 («conditional_rule.sum-zero-dimensional» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1542 : ¬(Finite (sp60)) :=
  propLogic49 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1543 : ¬(Finite (sp6)) :=
  propLogic49 _ _ _ fact1542 («conditional_rule.sum-finite» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1544 : ¬(Countable (sp60)) :=
  propLogic51 _ _ _ Shared02.fact264 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1545 : ¬(Countable (sp6)) :=
  propLogic49 _ _ _ fact1544 («conditional_rule.sum-countable» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1546 : FirstCountableTopology (sp60) :=
  propLogic58 _ _ _ Shared03.fact102 Shared02.fact277 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1547 : FirstCountableTopology (sp6) :=
  propLogic58 _ _ _ fact1546 fact1192 («conditional_rule.sum-first-countable» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1548 : SecondCountableTopology (sp60) :=
  propLogic58 _ _ _ Shared03.fact112 Shared02.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1549 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared00.fact277 Shared02.fact196 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1550 : SecondCountableTopology (sp6) :=
  propLogic58 _ _ _ fact1548 fact1549 («conditional_rule.sum-second-countable» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1551 : BaireSpace (sp60) :=
  propLogic58 _ _ _ Shared03.fact88 Shared02.fact273 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1552 : BaireSpace (sp6) :=
  propLogic58 _ _ _ fact1551 fact1195 («conditional_rule.sum-baire» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1553 : T0Space (sp60) :=
  propLogic58 _ _ _ Shared03.fact115 Shared02.fact262 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1554 : T0Space (sp6) :=
  propLogic58 _ _ _ fact1553 fact1197 («conditional_rule.sum-t0» (X := (sp60)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1555 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic41 _ _ _ fact1199 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1556 : ¬(T1Space (sp29)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1557 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic43 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1558 : ¬(T2Space (sp29)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1559 : TopologyByExample.DSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact100 fact1207 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1560 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact120 fact1209 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1561 : TopologyByExample.SoberSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact113 fact1211 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1562 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic41 _ _ _ fact1213 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1563 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact111 fact1215 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1564 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic41 _ _ _ fact1217 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1565 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic41 _ _ _ fact1219 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1566 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact98 fact1221 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1567 : ¬(CompactSpace (sp29)) :=
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1568 : LocallyCompactSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact97 fact1224 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1569 : ¬(PrespectralSpace (sp29)) :=
  propLogic41 _ _ _ fact1226 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1570 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact91 fact1228 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1571 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1572 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic43 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1573 : ¬(Finite (sp29)) :=
  propLogic43 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1574 : ¬(Countable (sp53)) :=
  propLogic43 _ _ _ Shared02.fact264 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1575 : ¬(Countable (sp29)) :=
  propLogic41 _ _ _ fact1574 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1576 : FirstCountableTopology (sp29) :=
  propLogic54 _ _ _ Shared03.fact102 fact1235 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1577 : SecondCountableTopology (sp53) :=
  propLogic54 _ _ _ Shared02.fact263 Shared00.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1578 : SecondCountableTopology (sp29) :=
  propLogic54 _ _ _ Shared03.fact112 fact1577 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1579 : BaireSpace (sp29) :=
  propLogic54 _ _ _ Shared03.fact88 fact1238 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1580 : T0Space (sp29) :=
  propLogic54 _ _ _ Shared03.fact115 fact1240 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact1581 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic41 _ _ _ fact1242 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1582 : ¬(T1Space (sp32)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1583 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic43 _ _ _ Shared03.fact106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1584 : ¬(T2Space (sp32)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1585 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic41 _ _ _ fact1250 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1586 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic41 _ _ _ fact1252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1587 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic41 _ _ _ fact1254 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1588 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic41 _ _ _ fact1256 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1589 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact111 fact1258 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1590 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic41 _ _ _ fact1260 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1591 : TopologyByExample.CSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact90 fact1262 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1592 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact98 fact1264 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1593 : ¬(CompactSpace (sp32)) :=
  propLogic43 _ _ _ Shared03.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1594 : LocallyCompactSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact97 fact1267 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1595 : ¬(PrespectralSpace (sp32)) :=
  propLogic41 _ _ _ fact1269 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1596 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact91 fact1271 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1597 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1598 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic43 _ _ _ Shared03.fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1599 : ¬(Finite (sp32)) :=
  propLogic43 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1600 : ¬(Countable (sp55)) :=
  propLogic43 _ _ _ Shared02.fact264 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1601 : ¬(Countable (sp32)) :=
  propLogic41 _ _ _ fact1600 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1602 : FirstCountableTopology (sp32) :=
  propLogic54 _ _ _ Shared03.fact102 fact1278 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1603 : SecondCountableTopology (sp55) :=
  propLogic54 _ _ _ Shared02.fact263 Shared02.fact196 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1604 : SecondCountableTopology (sp32) :=
  propLogic54 _ _ _ Shared03.fact112 fact1603 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1605 : BaireSpace (sp32) :=
  propLogic54 _ _ _ Shared03.fact88 fact1281 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1606 : T0Space (sp32) :=
  propLogic54 _ _ _ Shared03.fact115 fact1283 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1607 : TopologyByExample.DSpace (sp60) :=
  propLogic58 _ _ _ Shared03.fact100 Shared02.fact270 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1608 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic58 _ _ _ Shared03.fact120 Shared02.fact272 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1609 : TopologyByExample.SoberSpace (sp60) :=
  propLogic58 _ _ _ Shared03.fact113 Shared02.fact271 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1610 : TopologyByExample.CSpace (sp60) :=
  propLogic58 _ _ _ Shared03.fact90 Shared02.fact268 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1611 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ Shared00.fact264 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1612 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic56 _ _ _ fact1611 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1613 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1614 : ¬(T1Space (sp27)) :=
  propLogic56 _ _ _ fact1613 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1615 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1616 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic56 _ _ _ fact1615 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1617 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact202 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1618 : ¬(T2Space (sp27)) :=
  propLogic56 _ _ _ fact1617 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1619 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic56 _ _ _ fact1167 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1620 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic56 _ _ _ fact1169 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1621 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic56 _ _ _ fact1171 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1622 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ Shared00.fact265 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1623 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic56 _ _ _ fact1622 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1624 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact283 fact1174 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1625 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic43 _ _ _ Shared00.fact267 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic56 _ _ _ fact1625 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic56 _ _ _ fact1177 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact276 fact1179 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1629 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic54 _ _ _ Shared00.fact271 Shared02.fact186 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1630 : CompactSpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact275 fact1629 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1631 : LocallyCompactSpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact269 fact1182 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1632 : ¬(PrespectralSpace (sp27)) :=
  propLogic57 _ _ _ Shared02.fact266 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1633 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact274 fact1185 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1634 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic57 _ _ _ Shared02.fact282 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1635 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact204 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1636 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic56 _ _ _ fact1635 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1637 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ Shared02.fact192 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1638 : ¬(Finite (sp27)) :=
  propLogic56 _ _ _ fact1637 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1639 : ¬(Countable (sp27)) :=
  propLogic57 _ _ _ Shared02.fact264 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1640 : FirstCountableTopology (sp27) :=
  propLogic55 _ _ _ Shared02.fact277 fact1192 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1641 : SecondCountableTopology (sp27) :=
  propLogic55 _ _ _ Shared02.fact263 fact1549 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1642 : BaireSpace (sp27) :=
  propLogic55 _ _ _ Shared02.fact273 fact1195 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1643 : T0Space (sp27) :=
  propLogic55 _ _ _ Shared02.fact262 fact1197 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1644 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic43 _ _ _ Shared02.fact282 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1645 : ¬(Finite (sp53)) :=
  propLogic41 _ _ _ Shared00.fact276 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1646 : CompactSpace (sp55) :=
  propLogic54 _ _ _ Shared02.fact275 Shared02.fact186 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1647 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic43 _ _ _ Shared02.fact282 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1648 : ¬(Finite (sp55)) :=
  propLogic41 _ _ _ Shared02.fact192 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1649 : ¬(Finite TopologyByExample.UnitIntervalScottSpace) :=
  propLogic2 _ _ Shared02.fact264 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1650 : TopologyByExample.TDSpace (sp50) :=
  propLogic37 _ _ fact326 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1651 : ¬(T1Space (sp50)) :=
  have h3476 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3476
  have h3475 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3476
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3475
  have _h3474 : Nonempty (sp66) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1652 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have h3481 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3481
  have h3480 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3481
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3480
  have _h3479 : Nonempty (sp66) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1653 : ¬(T2Space (sp50)) :=
  have h3486 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3486
  have h3485 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3486
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3485
  have _h3484 : Nonempty (sp66) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1654 : TopologyByExample.DSpace (sp50) :=
  propLogic37 _ _ fact332 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1655 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic40 _ _ fact333 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1656 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic40 _ _ fact334 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1657 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic62 _ _ fact335 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1658 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic63 _ _ _ fact336 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1659 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic40 _ _ fact337 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1660 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic40 _ _ fact338 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1661 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic40 _ _ fact340 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1662 : ¬(CompactSpace (sp50)) :=
  propLogic40 _ _ fact342 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1663 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic40 _ _ fact344 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1664 : ¬(PrespectralSpace (sp50)) :=
  propLogic40 _ _ fact346 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1665 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic40 _ _ fact348 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1666 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic40 _ _ fact350 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1667 : ¬(ZeroDimensionalSpace (sp50)) :=
  have h3517 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3517
  have h3516 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3517
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3516
  have _h3515 : Nonempty (sp66) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1668 : ¬(Finite (sp50)) :=
  propLogic40 _ _ fact352 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1669 : Countable (sp50) :=
  propLogic37 _ _ fact354 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1670 : FirstCountableTopology (sp50) :=
  propLogic37 _ _ fact356 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1671 : SecondCountableTopology (sp50) :=
  propLogic37 _ _ fact358 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1672 : BaireSpace (sp50) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1673 : T0Space (sp50) :=
  propLogic37 _ _ fact361 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1674 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic40 _ _ fact373 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1675 : ¬(T1Space (sp4)) :=
  have h3535 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3535
  have _h3534 : Nonempty (sp18) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact1676 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have h3539 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3539
  have _h3538 : Nonempty (sp18) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact1677 : ¬(T2Space (sp4)) :=
  have h3543 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3543
  have _h3542 : Nonempty (sp18) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact1678 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic40 _ _ fact378 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1679 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic40 _ _ fact380 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1680 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic40 _ _ fact382 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1681 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic62 _ _ fact383 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1682 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic63 _ _ _ fact385 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1683 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic40 _ _ fact387 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1684 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic40 _ _ fact389 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1685 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic37 _ _ fact392 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1686 : ¬(CompactSpace (sp4)) :=
  propLogic40 _ _ fact394 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1687 : LocallyCompactSpace (sp4) :=
  propLogic37 _ _ fact397 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1688 : PrespectralSpace (sp4) :=
  propLogic37 _ _ fact400 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1689 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic40 _ _ fact402 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1690 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic40 _ _ fact404 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1691 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h3573 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3573
  have _h3572 : Nonempty (sp18) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact1692 : ¬(Finite (sp4)) :=
  propLogic40 _ _ fact406 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1693 : Countable (sp4) :=
  propLogic37 _ _ fact408 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1694 : FirstCountableTopology (sp4) :=
  propLogic37 _ _ fact410 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1695 : SecondCountableTopology (sp4) :=
  propLogic37 _ _ fact412 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1696 : BaireSpace (sp4) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1697 : T0Space (sp4) :=
  propLogic37 _ _ fact416 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1698 : TopologyByExample.TDSpace (sp25) :=
  propLogic37 _ _ fact417 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1699 : ¬(T1Space (sp25)) :=
  have h3591 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3591
  have _h3590 : Nonempty (sp44) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1700 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have h3595 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3595
  have _h3594 : Nonempty (sp44) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1701 : ¬(T2Space (sp25)) :=
  have h3599 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3599
  have _h3598 : Nonempty (sp44) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1702 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic40 _ _ fact377 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1703 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic40 _ _ fact379 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1704 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic40 _ _ fact381 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1705 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic62 _ _ fact421 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1706 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic63 _ _ _ fact384 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1707 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic40 _ _ fact386 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1708 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic40 _ _ fact388 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1709 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic37 _ _ fact391 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1710 : ¬(CompactSpace (sp25)) :=
  propLogic40 _ _ fact393 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1711 : LocallyCompactSpace (sp25) :=
  propLogic37 _ _ fact396 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1712 : PrespectralSpace (sp25) :=
  propLogic37 _ _ fact399 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1713 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic40 _ _ fact401 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1714 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic40 _ _ fact403 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1715 : ¬(ZeroDimensionalSpace (sp25)) :=
  have h3629 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3629
  have _h3628 : Nonempty (sp44) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1716 : ¬(Finite (sp25)) :=
  propLogic40 _ _ fact423 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1717 : Countable (sp25) :=
  propLogic37 _ _ fact407 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1718 : FirstCountableTopology (sp25) :=
  propLogic37 _ _ fact409 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1719 : SecondCountableTopology (sp25) :=
  propLogic37 _ _ fact411 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1720 : BaireSpace (sp25) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1721 : T0Space (sp25) :=
  propLogic37 _ _ fact415 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1722 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic40 _ _ fact424 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1723 : ¬(T1Space (sp21)) :=
  have h3647 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3647
  have _h3646 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1724 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have h3651 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3651
  have _h3650 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1725 : ¬(T2Space (sp21)) :=
  have h3655 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3655
  have _h3654 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1726 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic40 _ _ fact428 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1727 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic40 _ _ fact429 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1728 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic40 _ _ fact430 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1729 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic62 _ _ fact431 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1730 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic63 _ _ _ fact432 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1731 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic40 _ _ fact433 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1732 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic40 _ _ fact434 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1733 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic37 _ _ fact435 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1734 : CompactSpace (sp21) :=
  propLogic37 _ _ fact437 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1735 : LocallyCompactSpace (sp21) :=
  propLogic37 _ _ fact438 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1736 : PrespectralSpace (sp21) :=
  propLogic37 _ _ fact439 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1737 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic40 _ _ fact440 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1738 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic40 _ _ fact441 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1739 : ¬(ZeroDimensionalSpace (sp21)) :=
  have h3685 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3685
  have _h3684 : Nonempty (sp41) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1740 : ¬(Finite (sp21)) :=
  propLogic40 _ _ fact443 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1741 : Countable (sp21) :=
  propLogic37 _ _ fact444 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1742 : FirstCountableTopology (sp21) :=
  propLogic37 _ _ fact445 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1743 : SecondCountableTopology (sp21) :=
  propLogic37 _ _ fact446 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1744 : BaireSpace (sp21) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1745 : T0Space (sp21) :=
  propLogic37 _ _ fact448 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1746 : TopologyByExample.TDSpace (sp48) :=
  propLogic37 _ _ fact281 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1747 : ¬(T1Space (sp48)) :=
  have h3703 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h3703
  have h3704 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3704
  have _h3702 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1748 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have h3708 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h3708
  have h3709 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3709
  have _h3707 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1749 : ¬(T2Space (sp48)) :=
  have h3713 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h3713
  have h3714 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3714
  have _h3712 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1750 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic40 _ _ fact289 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1751 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic40 _ _ fact291 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1752 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic40 _ _ fact293 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1753 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic62 _ _ fact295 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1754 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic63 _ _ _ fact297 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1755 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic40 _ _ fact299 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1756 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic40 _ _ fact301 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1757 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic37 _ _ fact390 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1758 : CompactSpace (sp48) :=
  propLogic37 _ _ fact436 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1759 : LocallyCompactSpace (sp48) :=
  propLogic37 _ _ fact395 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1760 : PrespectralSpace (sp48) :=
  propLogic37 _ _ fact398 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1761 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic40 _ _ fact307 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1762 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic40 _ _ fact309 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1763 : ¬(ZeroDimensionalSpace (sp48)) :=
  have h3744 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  let : Nonempty TopologyByExample.TwoLimitSequence := h3744
  have h3745 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3745
  have _h3743 : Nonempty (sp63) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1764 : ¬(Finite (sp48)) :=
  propLogic40 _ _ fact313 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1765 : Countable (sp48) :=
  propLogic37 _ _ fact315 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1766 : FirstCountableTopology (sp48) :=
  propLogic37 _ _ fact317 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1767 : SecondCountableTopology (sp48) :=
  propLogic37 _ _ fact319 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1768 : BaireSpace (sp48) :=
  propLogic42 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1769 : T0Space (sp48) :=
  propLogic37 _ _ fact323 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1770 : ¬(TopologyByExample.TDSpace (sp62)) :=
  have _h3760 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3761 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact193 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1771 : ¬(T1Space (sp62)) :=
  have _h3764 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3765 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact213 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1772 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3768 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3769 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic47 _ _ _ Shared01.fact211 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1773 : ¬(T2Space (sp62)) :=
  have _h3772 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3773 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact214 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1774 : TopologyByExample.DSpace (sp62) :=
  propLogic26 _ _ _ Shared03.fact274 Shared01.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1775 : TopologyByExample.SoberSpace (sp62) :=
  propLogic26 _ _ _ Shared03.fact279 Shared01.fact199 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1776 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic0 _ _ fact1775 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp62)))
private theorem fact1777 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h3782 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3783 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact194 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1778 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h3786 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3787 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic70 _ _ _ _ _ Shared03.fact278 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1779 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h3790 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3791 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact264 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1780 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h3794 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3795 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact263 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1781 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic26 _ _ _ Shared03.fact271 Shared01.fact206 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1782 : CompactSpace (sp62) :=
  propLogic26 _ _ _ Shared03.fact268 Shared01.fact204 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1783 : LocallyCompactSpace (sp62) :=
  propLogic26 _ _ _ Shared03.fact270 Shared01.fact197 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1784 : PrespectralSpace (sp62) :=
  propLogic26 _ _ _ Shared03.fact269 Shared01.fact205 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1785 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h3806 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3807 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ _ _ Shared03.fact267 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1786 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h3810 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3811 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact277 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1787 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3814 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3815 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact216 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1788 : ¬(Finite (sp62)) :=
  have _h3818 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3819 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact208 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1789 : Countable (sp62) :=
  propLogic26 _ _ _ Shared03.fact273 Shared01.fact207 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1790 : FirstCountableTopology (sp62) :=
  propLogic26 _ _ _ Shared03.fact275 Shared01.fact210 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1791 : SecondCountableTopology (sp62) :=
  propLogic26 _ _ _ Shared03.fact272 Shared01.fact209 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1792 : BaireSpace (sp62) :=
  have _h3828 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h3829 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic65 _ _ _ _ _ _ _ Shared03.fact266 Shared01.fact197 Shared01.fact200 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1793 : T0Space (sp62) :=
  propLogic26 _ _ _ Shared03.fact280 Shared01.fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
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
theorem witness48 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact76, fact81, fact84, fact86, fact89, fact92, fact95, fact98, fact101, fact104, fact105, fact106, fact109, fact111, fact114, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (26880 : Nat).testBit i.val) :=
  Core.mk_realises 26880 (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact76) (dec_true fact81) (dec_false fact84) (dec_false fact86) (dec_true fact89) (dec_false fact92) (dec_true fact95) (dec_true fact98) (dec_false fact101) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact109) (dec_false fact111) (dec_false fact114) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact118, realises48⟩
-- 00000000100111100000000: sum(poset-two-zeros, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact120, fact121, fact122, fact123, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139, fact142, fact144, fact146, fact147, fact148, fact149, fact150, fact153, fact155, fact157, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (30976 : Nat).testBit i.val) :=
  Core.mk_realises 30976 (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_false fact131) (dec_true fact133) (dec_false fact135) (dec_false fact137) (dec_true fact139) (dec_true fact142) (dec_true fact144) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact161, realises56⟩
-- 00000000100101010000000: sum(real-scott, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (43264 : Nat).testBit i.val) :=
  Core.mk_realises 43264 (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact186, realises95⟩
-- 00000000100111010000000: open-extension(sum(real-scott, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (47360 : Nat).testBit i.val) :=
  Core.mk_realises 47360 (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_true fact199) (dec_true fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact210, realises103⟩
-- 00000000100101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact211, fact213, fact215, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact230, fact231, fact233, fact234, fact235, fact236, fact237, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (59648 : Nat).testBit i.val) :=
  Core.mk_realises 59648 (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_true fact227) (dec_true fact228) (dec_true fact230) (dec_false fact231) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59648 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact239, realises111⟩
-- 00000000100111110000000: sum(either-or, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact240, fact242, fact244, fact246, fact247, fact248, fact249, fact250, fact252, fact253, fact254, fact256, fact258, fact260, fact262, fact264, fact266, fact268, fact270, fact272, fact273, fact275, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (63744 : Nat).testBit i.val) :=
  Core.mk_realises 63744 (dec_false fact240) (dec_false fact242) (dec_false fact244) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_true fact256) (dec_true fact258) (dec_true fact260) (dec_true fact262) (dec_true fact264) (dec_false fact266) (dec_false fact268) (dec_false fact270) (dec_false fact272) (dec_false fact273) (dec_false fact275) (dec_false fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63744 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact278, realises119⟩
-- 00000000100111111000000: sum(nat-upper-alexandrov, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact119, fact212, fact214, fact216, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact141, fact143, fact145, fact229, fact279, fact232, fact280, fact152, fact154, fact156, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (129280 : Nat).testBit i.val) :=
  Core.mk_realises 129280 (dec_false fact119) (dec_false fact212) (dec_false fact214) (dec_false fact216) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_true fact132) (dec_false fact134) (dec_false fact136) (dec_true fact138) (dec_true fact141) (dec_true fact143) (dec_true fact145) (dec_true fact229) (dec_true fact279) (dec_false fact232) (dec_false fact280) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact160, realises127⟩
-- 10000000000000000001110: sum(rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness421 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact282, fact284, fact286, fact288, fact290, fact292, fact294, fact296, fact298, fact300, fact302, fact303, fact304, fact305, fact306, fact308, fact310, fact312, fact314, fact316, fact318, fact320, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises421 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  Core.mk_realises 3670017 (dec_true fact282) (dec_false fact284) (dec_false fact286) (dec_false fact288) (dec_false fact290) (dec_false fact292) (dec_false fact294) (dec_false fact296) (dec_false fact298) (dec_false fact300) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact308) (dec_false fact310) (dec_false fact312) (dec_false fact314) (dec_true fact316) (dec_true fact318) (dec_true fact320) (dec_false fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow421 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact324, realises421⟩
-- 11001000000000000001110: sum(cofinite-naturals, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness424 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact326, fact328, fact329, fact330, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact340, fact342, fact344, fact346, fact348, fact350, fact351, fact352, fact354, fact356, fact358, fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises424 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  Core.mk_realises 3670035 (dec_true fact326) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact340) (dec_false fact342) (dec_false fact344) (dec_false fact346) (dec_false fact348) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact354) (dec_true fact356) (dec_true fact358) (dec_false fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow424 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact361, realises424⟩
-- 11001110000000000001110: product(two-limit-sequence, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness427 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) := ⟨fact325, fact327, fact362, fact363, fact331, fact365, fact364, fact366, fact367, fact368, fact369, fact339, fact341, fact343, fact345, fact347, fact349, fact370, fact371, fact353, fact355, fact357, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises427 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (ℚ)) = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  Core.mk_realises 3670131 (dec_true fact325) (dec_true fact327) (dec_false fact362) (dec_false fact363) (dec_true fact331) (dec_true fact365) (dec_true fact364) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact339) (dec_false fact341) (dec_false fact343) (dec_false fact345) (dec_false fact347) (dec_false fact349) (dec_false fact370) (dec_false fact371) (dec_true fact353) (dec_true fact355) (dec_true fact357) (dec_false fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow427 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (ℚ)), inferInstance, fact360, realises427⟩
-- 00000000000101100001110: sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness434 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact373, fact374, fact375, fact376, fact378, fact380, fact382, fact383, fact385, fact387, fact389, fact392, fact394, fact397, fact400, fact402, fact404, fact405, fact406, fact408, fact410, fact412, fact414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises434 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  Core.mk_realises 3696640 (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact378) (dec_false fact380) (dec_false fact382) (dec_false fact383) (dec_false fact385) (dec_false fact387) (dec_false fact389) (dec_true fact392) (dec_false fact394) (dec_true fact397) (dec_true fact400) (dec_false fact402) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact408) (dec_true fact410) (dec_true fact412) (dec_false fact414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow434 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact416, realises434⟩
-- 10000000000101100001110: sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness435 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact417, fact418, fact419, fact420, fact377, fact379, fact381, fact421, fact384, fact386, fact388, fact391, fact393, fact396, fact399, fact401, fact403, fact422, fact423, fact407, fact409, fact411, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises435 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  Core.mk_realises 3696641 (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact377) (dec_false fact379) (dec_false fact381) (dec_false fact421) (dec_false fact384) (dec_false fact386) (dec_false fact388) (dec_true fact391) (dec_false fact393) (dec_true fact396) (dec_true fact399) (dec_false fact401) (dec_false fact403) (dec_false fact422) (dec_false fact423) (dec_true fact407) (dec_true fact409) (dec_true fact411) (dec_false fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow435 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact415, realises435⟩
-- 00000000000111100001110: sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness444 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises444 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  Core.mk_realises 3700736 (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_true fact437) (dec_true fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_true fact445) (dec_true fact446) (dec_false fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow444 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact448, realises444⟩
-- 10000000000111100001110: product(two-limit-sequence, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness445 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨fact281, fact283, fact285, fact287, fact289, fact291, fact293, fact295, fact297, fact299, fact301, fact390, fact436, fact395, fact398, fact307, fact309, fact311, fact313, fact315, fact317, fact319, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises445 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  Core.mk_realises 3700737 (dec_true fact281) (dec_false fact283) (dec_false fact285) (dec_false fact287) (dec_false fact289) (dec_false fact291) (dec_false fact293) (dec_false fact295) (dec_false fact297) (dec_false fact299) (dec_false fact301) (dec_true fact390) (dec_true fact436) (dec_true fact395) (dec_true fact398) (dec_false fact307) (dec_false fact309) (dec_false fact311) (dec_false fact313) (dec_true fact315) (dec_true fact317) (dec_true fact319) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow445 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)), inferInstance, fact323, realises445⟩
-- 00000000100101000000001: sum(sum(discrete-reals, nat-two-tops-alexandrov), sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness534 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact451, fact453, fact455, fact457, fact459, fact461, fact463, fact466, fact472, fact475, fact477, fact481, fact483, fact487, fact490, fact493, fact495, fact497, fact499, fact501, fact503, fact505, fact510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises534 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  Core.mk_realises 4204800 (dec_false fact451) (dec_false fact453) (dec_false fact455) (dec_false fact457) (dec_false fact459) (dec_false fact461) (dec_false fact463) (dec_false fact466) (dec_true fact472) (dec_false fact475) (dec_false fact477) (dec_true fact481) (dec_false fact483) (dec_true fact487) (dec_false fact490) (dec_false fact493) (dec_false fact495) (dec_false fact497) (dec_false fact499) (dec_false fact501) (dec_false fact503) (dec_false fact505) (dec_true fact510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow534 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact514, realises534⟩
-- 00001110100101000000001: sum(discrete-reals, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness535 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact515, fact518, fact521, fact524, fact527, fact533, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact548, fact549, fact550, fact551, fact552, fact553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises535 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  Core.mk_realises 4204912 (dec_false fact515) (dec_false fact518) (dec_false fact521) (dec_false fact524) (dec_true fact527) (dec_true fact533) (dec_true fact535) (dec_false fact536) (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_true fact540) (dec_false fact541) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow535 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact554, realises535⟩
-- 00000000100111000000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness547 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact569, fact570, fact571, fact572, fact575, fact576, fact577, fact580, fact581, fact583, fact584⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises547 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  Core.mk_realises 4208896 (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_true fact566) (dec_true fact569) (dec_true fact570) (dec_false fact571) (dec_false fact572) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact580) (dec_false fact581) (dec_false fact583) (dec_true fact584)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow547 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact585, realises547⟩
-- 00001110100111000000001: sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness548 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact450, fact517, fact520, fact523, fact526, fact532, fact534, fact465, fact471, fact474, fact476, fact480, fact568, fact486, fact489, fact492, fact574, fact547, fact587, fact579, fact502, fact582, fact509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises548 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  Core.mk_realises 4209008 (dec_false fact450) (dec_false fact517) (dec_false fact520) (dec_false fact523) (dec_true fact526) (dec_true fact532) (dec_true fact534) (dec_false fact465) (dec_true fact471) (dec_false fact474) (dec_false fact476) (dec_true fact480) (dec_true fact568) (dec_true fact486) (dec_false fact489) (dec_false fact492) (dec_false fact574) (dec_false fact547) (dec_false fact587) (dec_false fact579) (dec_false fact502) (dec_false fact582) (dec_true fact509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow548 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact513, realises548⟩
-- 00000000100101100000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness560 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact612⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises560 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  Core.mk_realises 4221184 (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_true fact599) (dec_false fact600) (dec_true fact601) (dec_true fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact612)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow560 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact613, realises560⟩
-- 00001110100101100000001: sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness561 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact66, fact615, fact617, fact619, fact620, fact623, fact624, fact75, fact80, fact83, fact85, fact88, fact91, fact94, fact97, fact100, fact103, fact626, fact628, fact108, fact110, fact113, fact611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises561 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  Core.mk_realises 4221296 (dec_false fact66) (dec_false fact615) (dec_false fact617) (dec_false fact619) (dec_true fact620) (dec_true fact623) (dec_true fact624) (dec_false fact75) (dec_true fact80) (dec_false fact83) (dec_false fact85) (dec_true fact88) (dec_false fact91) (dec_true fact94) (dec_true fact97) (dec_false fact100) (dec_false fact103) (dec_false fact626) (dec_false fact628) (dec_false fact108) (dec_false fact110) (dec_false fact113) (dec_true fact611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow561 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact117, realises561⟩
-- 00000000100111100000001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness573 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact630, fact631, fact632, fact633, fact635, fact637, fact639, fact641, fact643, fact645, fact647, fact649, fact651, fact653, fact655, fact656, fact657, fact658, fact659, fact661, fact663, fact665, fact667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises573 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  Core.mk_realises 4225280 (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_false fact641) (dec_true fact643) (dec_false fact645) (dec_false fact647) (dec_true fact649) (dec_true fact651) (dec_true fact653) (dec_true fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact661) (dec_false fact663) (dec_false fact665) (dec_true fact667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow573 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact669, realises573⟩
-- 00001110100111100000001: sum(poset-two-zeros, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness574 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact9, fact678, fact13, fact19, fact679, fact22, fact680, fact25, fact681, fact682, fact683, fact684, fact32, fact35, fact685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises574 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  Core.mk_realises 4225392 (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_true fact675) (dec_true fact676) (dec_false fact677) (dec_true fact9) (dec_false fact678) (dec_false fact13) (dec_true fact19) (dec_true fact679) (dec_true fact22) (dec_true fact680) (dec_false fact25) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact32) (dec_false fact35) (dec_true fact685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow574 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact39, realises574⟩
-- 00000000100101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness617 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact687, fact689, fact691, fact693, fact694, fact695, fact696, fact698, fact700, fact702, fact703, fact705, fact707, fact709, fact711, fact714, fact716, fact718, fact720, fact722, fact723, fact725, fact727⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises617 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  Core.mk_realises 4237568 (dec_false fact687) (dec_false fact689) (dec_false fact691) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact698) (dec_true fact700) (dec_false fact702) (dec_false fact703) (dec_true fact705) (dec_false fact707) (dec_true fact709) (dec_false fact711) (dec_true fact714) (dec_false fact716) (dec_false fact718) (dec_false fact720) (dec_false fact722) (dec_false fact723) (dec_false fact725) (dec_true fact727)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow617 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact729, realises617⟩
-- 00001110100101010000001: sum(discrete-reals, sum(unit-interval-scott, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness618 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact731, fact734, fact738, fact741, fact743, fact745, fact747, fact749, fact751, fact753, fact755, fact757, fact758, fact760, fact762, fact764, fact765, fact769, fact770, fact771, fact773, fact774, fact776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises618 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  Core.mk_realises 4237680 (dec_false fact731) (dec_false fact734) (dec_false fact738) (dec_false fact741) (dec_true fact743) (dec_true fact745) (dec_true fact747) (dec_false fact749) (dec_true fact751) (dec_false fact753) (dec_false fact755) (dec_true fact757) (dec_false fact758) (dec_true fact760) (dec_false fact762) (dec_true fact764) (dec_false fact765) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact773) (dec_false fact774) (dec_true fact776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow618 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact778, realises618⟩
-- 00000000100111010000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness630 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact779, fact781, fact783, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact800, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises630 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  Core.mk_realises 4241664 (dec_false fact779) (dec_false fact781) (dec_false fact783) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_false fact796) (dec_true fact797) (dec_false fact798) (dec_false fact800) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow630 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact807, realises630⟩
-- 00001110100111010000001: sum(unit-interval-scott, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness631 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact730, fact733, fact737, fact740, fact742, fact744, fact746, fact748, fact750, fact752, fact754, fact756, fact808, fact759, fact761, fact763, fact809, fact768, fact810, fact811, fact772, fact812, fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises631 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  Core.mk_realises 4241776 (dec_false fact730) (dec_false fact733) (dec_false fact737) (dec_false fact740) (dec_true fact742) (dec_true fact744) (dec_true fact746) (dec_false fact748) (dec_true fact750) (dec_false fact752) (dec_false fact754) (dec_true fact756) (dec_true fact808) (dec_true fact759) (dec_false fact761) (dec_true fact763) (dec_false fact809) (dec_false fact768) (dec_false fact810) (dec_false fact811) (dec_false fact772) (dec_false fact812) (dec_true fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow631 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact777, realises631⟩
-- 00000000100101110000001: sum(discrete-reals, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness642 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises642 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  Core.mk_realises 4253952 (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_false fact825) (dec_true fact826) (dec_true fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow642 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact836, realises642⟩
-- 00001110100101110000001: sum(discrete-reals, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness643 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises643 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  Core.mk_realises 4254064 (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_true fact842) (dec_true fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_false fact849) (dec_true fact850) (dec_true fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow643 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact860, realises643⟩
-- 00000000100111110000001: sum(either-or, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness654 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact884⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises654 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  Core.mk_realises 4258048 (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_true fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_true fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact884)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow654 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact885, realises654⟩
-- 00001110100111110000001: sum(either-or, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness655 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact886, fact887, fact888, fact889, fact891, fact893, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises655 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  Core.mk_realises 4258160 (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact891) (dec_true fact893) (dec_true fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_true fact900) (dec_true fact901) (dec_true fact902) (dec_true fact903) (dec_true fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow655 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact912, realises655⟩
-- 00000000100111111000001: sum(nat-two-tops-alexandrov, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness665 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact629, fact780, fact782, fact784, fact634, fact636, fact638, fact640, fact642, fact644, fact646, fact648, fact650, fact652, fact654, fact713, fact913, fact799, fact801, fact660, fact662, fact664, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises665 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  Core.mk_realises 4323584 (dec_false fact629) (dec_false fact780) (dec_false fact782) (dec_false fact784) (dec_false fact634) (dec_false fact636) (dec_false fact638) (dec_false fact640) (dec_true fact642) (dec_false fact644) (dec_false fact646) (dec_true fact648) (dec_true fact650) (dec_true fact652) (dec_true fact654) (dec_true fact713) (dec_true fact913) (dec_false fact799) (dec_false fact801) (dec_false fact660) (dec_false fact662) (dec_false fact664) (dec_true fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow665 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact668, realises665⟩
-- 00001110100111111000001: two-omega-one-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness666 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace) := ⟨fact65, fact732, fact736, fact739, fact525, fact529, fact528, fact74, fact8, fact82, fact12, fact18, fact140, fact17, fact16, fact177, fact15, fact767, fact735, fact151, fact31, fact34, fact507⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises666 : Core.studyRow (TopologyByExample.TwoOmegaOneTopScottSpace) = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  Core.mk_realises 4323696 (dec_false fact65) (dec_false fact732) (dec_false fact736) (dec_false fact739) (dec_true fact525) (dec_true fact529) (dec_true fact528) (dec_false fact74) (dec_true fact8) (dec_false fact82) (dec_false fact12) (dec_true fact18) (dec_true fact140) (dec_true fact17) (dec_true fact16) (dec_true fact177) (dec_true fact15) (dec_false fact767) (dec_false fact735) (dec_false fact151) (dec_false fact31) (dec_false fact34) (dec_true fact507)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow666 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoOmegaOneTopScottSpace), inferInstance, fact38, realises666⟩
-- 00000000100101000000101: sum(sum(discrete-reals, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness763 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact915, fact917, fact919, fact921, fact923, fact925, fact927, fact929, fact932, fact934, fact936, fact939, fact941, fact944, fact946, fact948, fact950, fact952, fact954, fact956, fact960, fact962, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises763 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  Core.mk_realises 5253376 (dec_false fact915) (dec_false fact917) (dec_false fact919) (dec_false fact921) (dec_false fact923) (dec_false fact925) (dec_false fact927) (dec_false fact929) (dec_true fact932) (dec_false fact934) (dec_false fact936) (dec_true fact939) (dec_false fact941) (dec_true fact944) (dec_false fact946) (dec_false fact948) (dec_false fact950) (dec_false fact952) (dec_false fact954) (dec_false fact956) (dec_true fact960) (dec_false fact962) (dec_true fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow763 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact968, realises763⟩
-- 00001110100101000000101: sum(discrete-reals, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness764 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact970, fact972, fact974, fact976, fact978, fact980, fact982, fact984, fact986, fact988, fact990, fact992, fact993, fact995, fact997, fact999, fact1000, fact1002, fact1003, fact1004, fact1006, fact1007, fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises764 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  Core.mk_realises 5253488 (dec_false fact970) (dec_false fact972) (dec_false fact974) (dec_false fact976) (dec_true fact978) (dec_true fact980) (dec_true fact982) (dec_false fact984) (dec_true fact986) (dec_false fact988) (dec_false fact990) (dec_true fact992) (dec_false fact993) (dec_true fact995) (dec_false fact997) (dec_false fact999) (dec_false fact1000) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1006) (dec_false fact1007) (dec_true fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow764 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1011, realises764⟩
-- 00000000101101000000101: sum(discrete-reals, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness766 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1013, fact1015, fact1017, fact1019, fact1020, fact1021, fact1022, fact1024, fact1025, fact1027, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises766 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  Core.mk_realises 5254400 (dec_false fact1013) (dec_false fact1015) (dec_false fact1017) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1024) (dec_true fact1025) (dec_false fact1027) (dec_true fact1029) (dec_true fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_false fact1041) (dec_true fact1042)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow766 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1043, realises766⟩
-- 00001110101101000000101: sum(discrete-reals, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness767 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises767 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  Core.mk_realises 5254512 (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_true fact1049) (dec_true fact1050) (dec_false fact1051) (dec_true fact1052) (dec_false fact1053) (dec_true fact1054) (dec_true fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_false fact1065) (dec_true fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow767 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1067, realises767⟩
-- 00001110100111000000101: sum(either-or, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness776 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1090, fact1091, fact1092⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises776 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  Core.mk_realises 5257584 (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072) (dec_true fact1073) (dec_true fact1074) (dec_false fact1075) (dec_true fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_true fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1090) (dec_false fact1091) (dec_true fact1092)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow776 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1093, realises776⟩
-- 00000000001111000000101: sum(unit-interval-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness777 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1094, fact1096, fact1098, fact1100, fact1102, fact1104, fact1106, fact1107, fact1109, fact1110, fact1112, fact1114, fact1116, fact1118, fact1119, fact1121, fact1123, fact1125, fact1127, fact1129, fact1131, fact1133, fact1135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises777 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  Core.mk_realises 5258240 (dec_false fact1094) (dec_false fact1096) (dec_false fact1098) (dec_false fact1100) (dec_false fact1102) (dec_false fact1104) (dec_false fact1106) (dec_false fact1107) (dec_false fact1109) (dec_false fact1110) (dec_true fact1112) (dec_true fact1114) (dec_true fact1116) (dec_true fact1118) (dec_false fact1119) (dec_false fact1121) (dec_false fact1123) (dec_false fact1125) (dec_false fact1127) (dec_false fact1129) (dec_true fact1131) (dec_false fact1133) (dec_true fact1135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow777 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1137, realises777⟩
-- 00001110101111000000101: sum(either-or, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness779 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises779 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  Core.mk_realises 5258608 (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_true fact1143) (dec_true fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_true fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_true fact1161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow779 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1162, realises779⟩
-- 00000000100101010000101: sum(sum(discrete-reals, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness832 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1163, fact1164, fact1165, fact1166, fact1168, fact1170, fact1172, fact1173, fact1175, fact1176, fact1178, fact1180, fact1181, fact1183, fact1184, fact1186, fact1187, fact1188, fact1189, fact1190, fact1193, fact1194, fact1196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises832 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  Core.mk_realises 5286144 (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1168) (dec_false fact1170) (dec_false fact1172) (dec_false fact1173) (dec_true fact1175) (dec_false fact1176) (dec_false fact1178) (dec_true fact1180) (dec_false fact1181) (dec_true fact1183) (dec_false fact1184) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1193) (dec_false fact1194) (dec_true fact1196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow832 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1198, realises832⟩
-- 00001110100101010000101: sum(discrete-reals, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness833 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1200, fact1202, fact1204, fact1206, fact1208, fact1210, fact1212, fact1214, fact1216, fact1218, fact1220, fact1222, fact1223, fact1225, fact1227, fact1229, fact1230, fact1232, fact1233, fact1234, fact1236, fact1237, fact1239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises833 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  Core.mk_realises 5286256 (dec_false fact1200) (dec_false fact1202) (dec_false fact1204) (dec_false fact1206) (dec_true fact1208) (dec_true fact1210) (dec_true fact1212) (dec_false fact1214) (dec_true fact1216) (dec_false fact1218) (dec_false fact1220) (dec_true fact1222) (dec_false fact1223) (dec_true fact1225) (dec_false fact1227) (dec_true fact1229) (dec_false fact1230) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1236) (dec_false fact1237) (dec_true fact1239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow833 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1241, realises833⟩
-- 00000000101101010000101: sum(discrete-reals, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness835 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1243, fact1245, fact1247, fact1249, fact1251, fact1253, fact1255, fact1257, fact1259, fact1261, fact1263, fact1265, fact1266, fact1268, fact1270, fact1272, fact1273, fact1275, fact1276, fact1277, fact1279, fact1280, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises835 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  Core.mk_realises 5287168 (dec_false fact1243) (dec_false fact1245) (dec_false fact1247) (dec_false fact1249) (dec_false fact1251) (dec_false fact1253) (dec_false fact1255) (dec_false fact1257) (dec_true fact1259) (dec_false fact1261) (dec_true fact1263) (dec_true fact1265) (dec_false fact1266) (dec_true fact1268) (dec_false fact1270) (dec_true fact1272) (dec_false fact1273) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1279) (dec_false fact1280) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow835 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1284, realises835⟩
-- 00001110101101010000101: sum(discrete-reals, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness836 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact686, fact688, fact690, fact692, fact1285, fact1286, fact1287, fact697, fact699, fact701, fact1288, fact704, fact706, fact708, fact710, fact712, fact715, fact717, fact719, fact721, fact1191, fact724, fact726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises836 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  Core.mk_realises 5287280 (dec_false fact686) (dec_false fact688) (dec_false fact690) (dec_false fact692) (dec_true fact1285) (dec_true fact1286) (dec_true fact1287) (dec_false fact697) (dec_true fact699) (dec_false fact701) (dec_true fact1288) (dec_true fact704) (dec_false fact706) (dec_true fact708) (dec_false fact710) (dec_true fact712) (dec_false fact715) (dec_false fact717) (dec_false fact719) (dec_false fact721) (dec_true fact1191) (dec_false fact724) (dec_true fact726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow836 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, fact728, realises836⟩
-- 00001110100111010000101: sum(either-or, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness845 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises845 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  Core.mk_realises 5290352 (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_true fact1294) (dec_true fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_true fact1302) (dec_true fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_false fact1311) (dec_true fact1312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow845 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1313, realises845⟩
-- 00000000001111010000101: sum(unit-interval-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness846 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises846 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  Core.mk_realises 5291008 (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_true fact1325) (dec_true fact1326) (dec_true fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_false fact1335) (dec_true fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow846 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1337, realises846⟩
-- 00001110101111010000101: sum(either-or, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness848 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises848 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  Core.mk_realises 5291376 (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_true fact1342) (dec_true fact1343) (dec_true fact1344) (dec_false fact1345) (dec_true fact1346) (dec_false fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350) (dec_true fact1351) (dec_false fact1352) (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1359) (dec_true fact1360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow848 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, fact1361, realises848⟩
-- 00000000100101000000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness910 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1363, fact1365, fact1367, fact1369, fact1370, fact1371, fact1372, fact1374, fact1376, fact1378, fact1380, fact1382, fact1384, fact1386, fact1387, fact1388, fact1390, fact1392, fact1394, fact1396, fact1398, fact1402, fact1404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises910 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  Core.mk_realises 7350528 (dec_false fact1363) (dec_false fact1365) (dec_false fact1367) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1374) (dec_true fact1376) (dec_false fact1378) (dec_false fact1380) (dec_true fact1382) (dec_false fact1384) (dec_true fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1390) (dec_false fact1392) (dec_false fact1394) (dec_false fact1396) (dec_true fact1398) (dec_true fact1402) (dec_true fact1404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow910 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1406, realises910⟩
-- 00001110100101000000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness911 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1427, fact1428, fact1430, fact1431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises911 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  Core.mk_realises 7350640 (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413) (dec_false fact1414) (dec_true fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_false fact1419) (dec_true fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1427) (dec_true fact1428) (dec_true fact1430) (dec_true fact1431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow911 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1432, realises911⟩
-- 00000000101101000000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness913 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises913 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  Core.mk_realises 7351552 (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_true fact1443) (dec_true fact1444) (dec_false fact1445) (dec_true fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_true fact1453) (dec_true fact1454) (dec_true fact1455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow913 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1456, realises913⟩
-- 00001110101101000000111: sum(khalimsky-line, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness914 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises914 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  Core.mk_realises 7351664 (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_true fact1467) (dec_true fact1468) (dec_false fact1469) (dec_true fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_true fact1478) (dec_true fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow914 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1480, realises914⟩
-- 00000000100111000000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness922 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1494, fact1495, fact1496, fact1497, fact1499, fact1500, fact1502, fact1503, fact1504, fact1505, fact1506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises922 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  Core.mk_realises 7354624 (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1491) (dec_true fact1492) (dec_true fact1494) (dec_true fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1499) (dec_false fact1500) (dec_false fact1502) (dec_false fact1503) (dec_true fact1504) (dec_true fact1505) (dec_true fact1506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow922 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1507, realises922⟩
-- 00001110100111000000111: sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness923 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact969, fact971, fact973, fact975, fact977, fact979, fact981, fact983, fact985, fact987, fact989, fact991, fact1080, fact994, fact996, fact998, fact1508, fact1001, fact1509, fact1426, fact1005, fact1429, fact1008⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises923 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  Core.mk_realises 7354736 (dec_false fact969) (dec_false fact971) (dec_false fact973) (dec_false fact975) (dec_true fact977) (dec_true fact979) (dec_true fact981) (dec_false fact983) (dec_true fact985) (dec_false fact987) (dec_false fact989) (dec_true fact991) (dec_true fact1080) (dec_true fact994) (dec_false fact996) (dec_false fact998) (dec_false fact1508) (dec_false fact1001) (dec_false fact1509) (dec_false fact1426) (dec_true fact1005) (dec_true fact1429) (dec_true fact1008)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow923 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1010, realises923⟩
-- 00000000101111000000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness925 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1012, fact1014, fact1016, fact1018, fact922, fact924, fact926, fact1023, fact931, fact1026, fact1028, fact938, fact1493, fact943, fact945, fact947, fact1498, fact1036, fact1501, fact1395, fact959, fact1401, fact964⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises925 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  Core.mk_realises 7355648 (dec_false fact1012) (dec_false fact1014) (dec_false fact1016) (dec_false fact1018) (dec_false fact922) (dec_false fact924) (dec_false fact926) (dec_false fact1023) (dec_true fact931) (dec_false fact1026) (dec_true fact1028) (dec_true fact938) (dec_true fact1493) (dec_true fact943) (dec_false fact945) (dec_false fact947) (dec_false fact1498) (dec_false fact1036) (dec_false fact1501) (dec_false fact1395) (dec_true fact959) (dec_true fact1401) (dec_true fact964)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow925 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact967, realises925⟩
-- 00001110101111000000111: product(poset-two-zeros, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness926 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact449, fact516, fact519, fact522, fact469, fact531, fact530, fact464, fact470, fact473, fact468, fact479, fact567, fact485, fact488, fact491, fact573, fact546, fact586, fact578, fact958, fact1400, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises926 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  Core.mk_realises 7355760 (dec_false fact449) (dec_false fact516) (dec_false fact519) (dec_false fact522) (dec_true fact469) (dec_true fact531) (dec_true fact530) (dec_false fact464) (dec_true fact470) (dec_false fact473) (dec_true fact468) (dec_true fact479) (dec_true fact567) (dec_true fact485) (dec_false fact488) (dec_false fact491) (dec_false fact573) (dec_false fact546) (dec_false fact586) (dec_false fact578) (dec_true fact958) (dec_true fact1400) (dec_true fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow926 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)), inferInstance, fact512, realises926⟩
-- 00000000100101010000111: sum(sum(khalimsky-line, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness973 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1511, fact1513, fact1515, fact1517, fact1518, fact1519, fact1520, fact1522, fact1524, fact1526, fact1527, fact1529, fact1531, fact1533, fact1535, fact1537, fact1539, fact1541, fact1543, fact1545, fact1547, fact1550, fact1552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises973 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  Core.mk_realises 7383296 (dec_false fact1511) (dec_false fact1513) (dec_false fact1515) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1522) (dec_true fact1524) (dec_false fact1526) (dec_false fact1527) (dec_true fact1529) (dec_false fact1531) (dec_true fact1533) (dec_false fact1535) (dec_true fact1537) (dec_false fact1539) (dec_false fact1541) (dec_false fact1543) (dec_false fact1545) (dec_true fact1547) (dec_true fact1550) (dec_true fact1552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow973 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1554, realises973⟩
-- 00001110100101010000111: sum(khalimsky-line, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness974 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1575, fact1576, fact1578, fact1579⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises974 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  Core.mk_realises 7383408 (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_false fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_false fact1567) (dec_true fact1568) (dec_false fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1575) (dec_true fact1576) (dec_true fact1578) (dec_true fact1579)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow974 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1580, realises974⟩
-- 00000000101101010000111: sum(khalimsky-line, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness976 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1601, fact1602, fact1604, fact1605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises976 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  Core.mk_realises 7384320 (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_false fact1590) (dec_true fact1591) (dec_true fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_true fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1601) (dec_true fact1602) (dec_true fact1604) (dec_true fact1605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow976 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1606, realises976⟩
-- 00001110101101010000111: sum(khalimsky-line, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness977 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1510, fact1512, fact1514, fact1516, fact1607, fact1608, fact1609, fact1521, fact1523, fact1525, fact1610, fact1528, fact1530, fact1532, fact1534, fact1536, fact1538, fact1540, fact1542, fact1544, fact1546, fact1548, fact1551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises977 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  Core.mk_realises 7384432 (dec_false fact1510) (dec_false fact1512) (dec_false fact1514) (dec_false fact1516) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_false fact1521) (dec_true fact1523) (dec_false fact1525) (dec_true fact1610) (dec_true fact1528) (dec_false fact1530) (dec_true fact1532) (dec_false fact1534) (dec_true fact1536) (dec_false fact1538) (dec_false fact1540) (dec_false fact1542) (dec_false fact1544) (dec_true fact1546) (dec_true fact1548) (dec_true fact1551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow977 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, fact1553, realises977⟩
-- 00000000100111010000111: sum(unit-interval-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness985 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1612, fact1614, fact1616, fact1618, fact1619, fact1620, fact1621, fact1623, fact1624, fact1626, fact1627, fact1628, fact1630, fact1631, fact1632, fact1633, fact1634, fact1636, fact1638, fact1639, fact1640, fact1641, fact1642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises985 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  Core.mk_realises 7387392 (dec_false fact1612) (dec_false fact1614) (dec_false fact1616) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1623) (dec_true fact1624) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_true fact1630) (dec_true fact1631) (dec_false fact1632) (dec_true fact1633) (dec_false fact1634) (dec_false fact1636) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow985 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1643, realises985⟩
-- 00001110100111010000111: sum(unit-interval-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness986 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1199, fact1201, fact1203, fact1205, fact1207, fact1209, fact1211, fact1213, fact1215, fact1217, fact1219, fact1221, fact1301, fact1224, fact1226, fact1228, fact1644, fact1231, fact1645, fact1574, fact1235, fact1577, fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises986 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  Core.mk_realises 7387504 (dec_false fact1199) (dec_false fact1201) (dec_false fact1203) (dec_false fact1205) (dec_true fact1207) (dec_true fact1209) (dec_true fact1211) (dec_false fact1213) (dec_true fact1215) (dec_false fact1217) (dec_false fact1219) (dec_true fact1221) (dec_true fact1301) (dec_true fact1224) (dec_false fact1226) (dec_true fact1228) (dec_false fact1644) (dec_false fact1231) (dec_false fact1645) (dec_false fact1574) (dec_true fact1235) (dec_true fact1577) (dec_true fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow986 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1240, realises986⟩
-- 00000000101111010000111: sum(unit-interval-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness988 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1242, fact1244, fact1246, fact1248, fact1250, fact1252, fact1254, fact1256, fact1258, fact1260, fact1262, fact1264, fact1646, fact1267, fact1269, fact1271, fact1647, fact1274, fact1648, fact1600, fact1278, fact1603, fact1281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises988 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  Core.mk_realises 7388416 (dec_false fact1242) (dec_false fact1244) (dec_false fact1246) (dec_false fact1248) (dec_false fact1250) (dec_false fact1252) (dec_false fact1254) (dec_false fact1256) (dec_true fact1258) (dec_false fact1260) (dec_true fact1262) (dec_true fact1264) (dec_true fact1646) (dec_true fact1267) (dec_false fact1269) (dec_true fact1271) (dec_false fact1647) (dec_false fact1274) (dec_false fact1648) (dec_false fact1600) (dec_true fact1278) (dec_true fact1603) (dec_true fact1281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow988 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1283, realises988⟩
-- 00001110101111010000111: unit-interval-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness989 : (¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T1Space TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T2Space TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (CompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Finite TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Countable TopologyByExample.UnitIntervalScottSpace)) ∧ (FirstCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (SecondCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (BaireSpace TopologyByExample.UnitIntervalScottSpace) := ⟨Shared02.fact278, Shared02.fact279, Shared02.fact281, Shared02.fact284, Shared02.fact270, Shared02.fact272, Shared02.fact271, Shared02.fact265, Shared02.fact283, Shared02.fact267, Shared02.fact268, Shared02.fact276, Shared02.fact275, Shared02.fact269, Shared02.fact266, Shared02.fact274, Shared02.fact282, Shared02.fact285, fact1649, Shared02.fact264, Shared02.fact277, Shared02.fact263, Shared02.fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises989 : Core.studyRow (TopologyByExample.UnitIntervalScottSpace) = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  Core.mk_realises 7388528 (dec_false Shared02.fact278) (dec_false Shared02.fact279) (dec_false Shared02.fact281) (dec_false Shared02.fact284) (dec_true Shared02.fact270) (dec_true Shared02.fact272) (dec_true Shared02.fact271) (dec_false Shared02.fact265) (dec_true Shared02.fact283) (dec_false Shared02.fact267) (dec_true Shared02.fact268) (dec_true Shared02.fact276) (dec_true Shared02.fact275) (dec_true Shared02.fact269) (dec_false Shared02.fact266) (dec_true Shared02.fact274) (dec_false Shared02.fact282) (dec_false Shared02.fact285) (dec_false fact1649) (dec_false Shared02.fact264) (dec_true Shared02.fact277) (dec_true Shared02.fact263) (dec_true Shared02.fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow989 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UnitIntervalScottSpace), inferInstance, Shared02.fact262, realises989⟩
-- 10001000000000000001111: closed-extension(sum(cofinite-naturals, product(two-limit-sequence, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1018 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1018 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  Core.mk_realises 7864337 (dec_true fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1018 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))), inferInstance, fact1673, realises1018⟩
-- 00000000000101100001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1028 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1028 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  Core.mk_realises 7890944 (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_true fact1685) (dec_false fact1686) (dec_true fact1687) (dec_true fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1028 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1697, realises1028⟩
-- 10000000000101100001111: closed-extension(sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1029 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1029 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  Core.mk_realises 7890945 (dec_true fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_true fact1711) (dec_true fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_true fact1717) (dec_true fact1718) (dec_true fact1719) (dec_true fact1720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1029 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1721, realises1029⟩
-- 00000000000111100001111: closed-extension(sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1043 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1043 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  Core.mk_realises 7895040 (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733) (dec_true fact1734) (dec_true fact1735) (dec_true fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_true fact1741) (dec_true fact1742) (dec_true fact1743) (dec_true fact1744)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1043 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1745, realises1043⟩
-- 10000000000111100001111: closed-extension(product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1044 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1044 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  Core.mk_realises 7895041 (dec_true fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_true fact1757) (dec_true fact1758) (dec_true fact1759) (dec_true fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_true fact1765) (dec_true fact1766) (dec_true fact1767) (dec_true fact1768)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1044 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1769, realises1044⟩
-- 00001110000111100001111: product(two-limit-sequence, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1047 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1770, fact1771, fact1772, fact1773, fact1774, fact1776, fact1775, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1047 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  Core.mk_realises 7895152 (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_true fact1774) (dec_true fact1776) (dec_true fact1775) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_true fact1781) (dec_true fact1782) (dec_true fact1783) (dec_true fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_true fact1789) (dec_true fact1790) (dec_true fact1791) (dec_true fact1792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1047 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1793, realises1047⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
