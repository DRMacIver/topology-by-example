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
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
private noncomputable abbrev sp6 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp15 := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp27 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp28 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp32 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp36 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp40 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp43 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp44 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp46 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp47 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp48 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp49 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp52 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp53 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp54 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp55 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp57 := TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp58 := (TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp62 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp63 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp64 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := (ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic67 _ _ _ Shared02.fact354 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact1 : ¬(T1Space (sp27)) :=
  propLogic67 _ _ _ Shared01.fact765 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact725 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact3 : ¬(T2Space (sp27)) :=
  propLogic67 _ _ _ Shared00.fact731 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic67 _ _ _ Shared02.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic67 _ _ _ Shared02.fact349 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic67 _ _ _ Shared02.fact350 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic67 _ _ _ Shared00.fact712 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact8 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic64 _ _ _ Shared01.fact96 Shared01.fact1166 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact9 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic65 _ _ _ Shared00.fact727 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact714 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact691 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic66 _ _ _ fact11 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact697 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact14 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic66 _ _ _ fact13 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact15 : ¬(CompactSpace (sp27)) :=
  propLogic67 _ _ _ Shared01.fact737 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact16 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact698 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact17 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic66 _ _ _ fact16 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact18 : ¬(PrespectralSpace (sp27)) :=
  propLogic67 _ _ _ Shared01.fact739 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact19 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact735 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact20 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic66 _ _ _ fact19 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact21 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact726 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact732 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact23 : ¬(Finite (sp27)) :=
  propLogic67 _ _ _ Shared00.fact722 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact24 : ¬(Countable (sp27)) :=
  propLogic67 _ _ _ Shared00.fact711 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact25 : ¬(FirstCountableTopology (sp54)) :=
  propLogic44 _ _ _ Shared02.fact686 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact26 : ¬(FirstCountableTopology (sp27)) :=
  propLogic66 _ _ _ fact25 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact27 : ¬(SecondCountableTopology (sp54)) :=
  propLogic44 _ _ _ Shared02.fact690 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact28 : ¬(SecondCountableTopology (sp27)) :=
  propLogic66 _ _ _ fact27 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact29 : ¬(BaireSpace (sp27)) :=
  propLogic67 _ _ _ Shared01.fact733 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact30 : T0Space (sp54) :=
  propLogic64 _ _ _ Shared02.fact731 Shared03.fact763 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact31 : T0Space (sp27) :=
  propLogic65 _ _ _ Shared02.fact348 fact30 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact32 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic54 _ _ _ Shared02.fact728 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact33 : ¬(T1Space (sp43)) :=
  propLogic54 _ _ _ Shared01.fact245 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact34 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic54 _ _ _ Shared01.fact244 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact35 : ¬(T2Space (sp43)) :=
  propLogic54 _ _ _ Shared01.fact246 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact36 : TopologyByExample.DSpace (sp43) :=
  propLogic63 _ _ _ Shared02.fact709 Shared02.fact657 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact37 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic54 _ _ _ Shared02.fact725 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact38 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic54 _ _ _ Shared02.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact39 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic54 _ _ _ Shared02.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact40 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic63 _ _ _ Shared01.fact96 Shared02.fact665 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact41 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic54 _ _ _ Shared02.fact692 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact42 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic54 _ _ _ Shared02.fact691 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact43 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic54 _ _ _ Shared02.fact697 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact44 : ¬(CompactSpace (sp43)) :=
  propLogic54 _ _ _ Shared02.fact715 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact45 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic54 _ _ _ Shared02.fact698 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact46 : ¬(PrespectralSpace (sp43)) :=
  propLogic54 _ _ _ Shared02.fact699 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact47 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic55 _ _ _ Shared02.fact648 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact48 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic54 _ _ _ Shared02.fact716 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic54 _ _ _ Shared01.fact248 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact50 : ¬(Finite (sp43)) :=
  propLogic54 _ _ _ Shared02.fact711 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact51 : ¬(Countable (sp43)) :=
  propLogic55 _ _ _ Shared02.fact655 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact52 : ¬(FirstCountableTopology (sp43)) :=
  propLogic54 _ _ _ Shared02.fact686 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact53 : ¬(SecondCountableTopology (sp43)) :=
  propLogic54 _ _ _ Shared02.fact690 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact54 : ¬(BaireSpace (sp43)) :=
  propLogic54 _ _ _ Shared01.fact243 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact55 : T0Space (sp43) :=
  propLogic63 _ _ _ Shared02.fact731 Shared02.fact672 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact56 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
private theorem fact57 : ¬(TopologyByExample.TDSpace (sp59)) :=
  have _h115 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h116 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact56 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic55 _ _ _ fact57 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact59 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem fact60 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact61 : ¬(T1Space (sp59)) :=
  have _h123 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h124 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact60 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact62 : ¬(T1Space (sp32)) :=
  propLogic55 _ _ _ fact61 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact63 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem fact64 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic17 _ _ _ fact63 fact59 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact65 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact66 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h133 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h134 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic59 _ _ _ fact65 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact67 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic55 _ _ _ fact66 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact68 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact69 : ¬(T2Space (sp59)) :=
  have _h141 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h142 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact68 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact70 : ¬(T2Space (sp32)) :=
  propLogic55 _ _ _ fact69 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact71 : ¬(TopologyByExample.DSpace (sp59)) :=
  have _h147 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h148 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact59 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact72 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic55 _ _ _ fact71 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact73 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  have _h153 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h154 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic80 _ _ _ _ _ fact64 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact74 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic55 _ _ _ fact73 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact75 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
private theorem fact76 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem fact77 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic6 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact78 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  have _h161 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h162 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact77 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact79 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic55 _ _ _ fact78 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact80 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact81 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
private theorem fact82 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic62 _ _ _ _ fact63 fact80 fact81 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact83 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h169 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h170 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact82 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic55 _ _ _ fact83 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
private theorem fact86 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h175 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h176 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic80 _ _ _ _ _ fact85 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact87 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic55 _ _ _ fact86 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact88 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact90 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h185 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h186 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact89 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic55 _ _ _ fact90 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h191 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h192 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact88 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact93 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic55 _ _ _ fact92 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact94 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic26 _ _ _ Shared02.fact989 fact75 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact95 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic63 _ _ _ Shared01.fact586 fact94 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact96 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem fact97 : ¬(CompactSpace (sp59)) :=
  have _h201 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h202 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact96 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact98 : ¬(CompactSpace (sp32)) :=
  propLogic55 _ _ _ fact97 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact99 : ¬(LocallyCompactSpace (sp59)) :=
  have _h207 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h208 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic59 _ _ _ fact76 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact100 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic55 _ _ _ fact99 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact101 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact102 : ¬(PrespectralSpace (sp59)) :=
  have _h215 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h216 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact101 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact103 : ¬(PrespectralSpace (sp32)) :=
  propLogic55 _ _ _ fact102 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact104 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h221 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h222 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic58 _ _ _ _ _ Shared02.fact695 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact105 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic55 _ _ _ fact104 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact106 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact107 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h229 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h230 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact106 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact108 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic55 _ _ _ fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact109 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact110 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic6 _ _ _ fact63 fact109 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h239 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h240 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact110 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact112 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic55 _ _ _ fact111 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact113 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact114 : ¬(Finite (sp59)) :=
  have _h247 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h248 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact113 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact115 : ¬(Finite (sp32)) :=
  propLogic55 _ _ _ fact114 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact116 : ¬(Countable (sp59)) :=
  have _h253 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h254 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic55 _ _ _ fact81 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact117 : ¬(Countable (sp32)) :=
  propLogic55 _ _ _ fact116 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact118 : ¬(FirstCountableTopology (sp32)) :=
  propLogic54 _ _ _ Shared01.fact891 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact119 : ¬(SecondCountableTopology (sp32)) :=
  propLogic54 _ _ _ Shared01.fact901 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact120 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact121 : ¬(BaireSpace (sp59)) :=
  have _h263 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h264 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic81 _ _ _ _ _ _ _ fact120 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact122 : ¬(BaireSpace (sp32)) :=
  propLogic55 _ _ _ fact121 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact123 : T0Space (sp59) :=
  propLogic26 _ _ _ Shared02.fact730 fact63 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact124 : T0Space (sp32) :=
  propLogic63 _ _ _ Shared02.fact744 fact123 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact125 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic79 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp27)))
private theorem fact126 : ¬(T1Space (sp8)) :=
  have h275 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h275
  have _h274 : Nonempty (sp27) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact127 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have h279 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h279
  have _h278 : Nonempty (sp27) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact128 : ¬(T2Space (sp8)) :=
  have h283 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h283
  have _h282 : Nonempty (sp27) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact129 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic79 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact130 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic79 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact131 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic79 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact132 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic79 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact133 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic69 _ _ fact9 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact134 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic79 _ _ fact10 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact135 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic79 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact136 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic79 _ _ fact14 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact137 : CompactSpace (sp8) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact138 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic79 _ _ fact17 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact139 : ¬(PrespectralSpace (sp8)) :=
  propLogic79 _ _ fact18 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact140 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic79 _ _ fact20 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact141 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic79 _ _ fact21 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp8)) :=
  have h313 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h313
  have _h312 : Nonempty (sp27) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact143 : ¬(Finite (sp8)) :=
  propLogic79 _ _ fact23 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact144 : ¬(Countable (sp8)) :=
  propLogic79 _ _ fact24 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact145 : ¬(FirstCountableTopology (sp8)) :=
  propLogic79 _ _ fact26 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact146 : ¬(SecondCountableTopology (sp8)) :=
  propLogic79 _ _ fact28 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact147 : ¬(BaireSpace (sp8)) :=
  propLogic79 _ _ fact29 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact148 : T0Space (sp8) :=
  propLogic69 _ _ fact31 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact149 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic79 _ _ fact32 («conditional_rule.open-extension-t-d» (X := (sp43)))
private theorem fact150 : ¬(T1Space (sp22)) :=
  have h331 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h331
  have _h330 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact151 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have h335 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h335
  have _h334 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact152 : ¬(T2Space (sp22)) :=
  have h339 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h339
  have _h338 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact153 : TopologyByExample.DSpace (sp22) :=
  propLogic69 _ _ fact36 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact154 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic79 _ _ fact37 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact155 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic79 _ _ fact38 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact156 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic79 _ _ fact39 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact157 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic69 _ _ fact40 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact158 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic79 _ _ fact41 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact159 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic79 _ _ fact42 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact160 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic79 _ _ fact43 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact161 : CompactSpace (sp22) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact162 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic79 _ _ fact45 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact163 : ¬(PrespectralSpace (sp22)) :=
  propLogic79 _ _ fact46 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact164 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic79 _ _ fact47 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact165 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic79 _ _ fact48 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact166 : ¬(ZeroDimensionalSpace (sp22)) :=
  have h369 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h369
  have _h368 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact167 : ¬(Finite (sp22)) :=
  propLogic79 _ _ fact50 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact168 : ¬(Countable (sp22)) :=
  propLogic79 _ _ fact51 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact169 : ¬(FirstCountableTopology (sp22)) :=
  propLogic79 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact170 : ¬(SecondCountableTopology (sp22)) :=
  propLogic79 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact171 : ¬(BaireSpace (sp22)) :=
  propLogic79 _ _ fact54 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact172 : T0Space (sp22) :=
  propLogic69 _ _ fact55 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact173 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic79 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp32)))
private theorem fact174 : ¬(T1Space (sp14)) :=
  have h387 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h387
  have _h386 : Nonempty (sp32) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact175 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have h391 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h391
  have _h390 : Nonempty (sp32) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact176 : ¬(T2Space (sp14)) :=
  have h395 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h395
  have _h394 : Nonempty (sp32) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact177 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic79 _ _ fact72 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact178 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic79 _ _ fact74 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact179 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic79 _ _ fact79 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact180 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic79 _ _ fact84 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact181 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic79 _ _ fact87 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact182 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic79 _ _ fact91 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact183 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic79 _ _ fact93 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact184 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic69 _ _ fact95 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact185 : CompactSpace (sp14) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact186 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic79 _ _ fact100 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact187 : ¬(PrespectralSpace (sp14)) :=
  propLogic79 _ _ fact103 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact188 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic79 _ _ fact105 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact189 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic79 _ _ fact108 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact190 : ¬(ZeroDimensionalSpace (sp14)) :=
  have h425 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h425
  have _h424 : Nonempty (sp32) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact191 : ¬(Finite (sp14)) :=
  propLogic79 _ _ fact115 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact192 : ¬(Countable (sp14)) :=
  propLogic79 _ _ fact117 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact193 : ¬(FirstCountableTopology (sp14)) :=
  propLogic79 _ _ fact118 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact194 : ¬(SecondCountableTopology (sp14)) :=
  propLogic79 _ _ fact119 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact195 : ¬(BaireSpace (sp14)) :=
  propLogic79 _ _ fact122 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact196 : T0Space (sp14) :=
  propLogic69 _ _ fact124 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact197 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact728 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact198 : ¬(T1Space (sp52)) :=
  propLogic55 _ _ _ Shared01.fact245 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact199 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic55 _ _ _ Shared01.fact244 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact200 : ¬(T2Space (sp52)) :=
  propLogic55 _ _ _ Shared01.fact246 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact201 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic54 _ _ _ Shared02.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact202 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact725 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact203 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact204 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic55 _ _ _ Shared02.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact205 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic63 _ _ _ Shared00.fact727 Shared01.fact96 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact206 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact692 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact207 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact691 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact208 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact697 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact209 : ¬(CompactSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact715 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact210 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact698 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact211 : ¬(PrespectralSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact699 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact212 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic63 _ _ _ Shared00.fact717 Shared01.fact80 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact213 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact716 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact214 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic55 _ _ _ Shared01.fact248 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact215 : ¬(Finite (sp52)) :=
  propLogic55 _ _ _ Shared02.fact711 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact216 : ¬(Countable (sp52)) :=
  propLogic54 _ _ _ Shared00.fact711 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact217 : ¬(FirstCountableTopology (sp52)) :=
  propLogic55 _ _ _ Shared02.fact686 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact218 : ¬(SecondCountableTopology (sp52)) :=
  propLogic55 _ _ _ Shared02.fact690 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact219 : ¬(BaireSpace (sp52)) :=
  propLogic55 _ _ _ Shared01.fact243 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact220 : T0Space (sp52) :=
  propLogic63 _ _ _ Shared02.fact348 Shared02.fact731 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact221 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic55 _ _ _ Shared02.fact728 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact222 : ¬(T1Space (sp36)) :=
  propLogic54 _ _ _ Shared01.fact229 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact223 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic54 _ _ _ Shared01.fact213 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact224 : ¬(T2Space (sp36)) :=
  propLogic54 _ _ _ Shared01.fact231 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact225 : TopologyByExample.DSpace (sp36) :=
  propLogic63 _ _ _ Shared01.fact204 Shared02.fact709 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact226 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic55 _ _ _ Shared02.fact725 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact227 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic55 _ _ _ Shared02.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact228 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic55 _ _ _ Shared02.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact229 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic63 _ _ _ Shared01.fact218 Shared01.fact96 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact230 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic55 _ _ _ Shared02.fact692 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact231 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic55 _ _ _ Shared02.fact691 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact232 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic55 _ _ _ Shared02.fact697 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact233 : ¬(CompactSpace (sp36)) :=
  propLogic55 _ _ _ Shared02.fact715 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact234 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic55 _ _ _ Shared02.fact698 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact235 : ¬(PrespectralSpace (sp36)) :=
  propLogic55 _ _ _ Shared02.fact699 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact236 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic63 _ _ _ Shared01.fact190 Shared01.fact80 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact237 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic54 _ _ _ Shared01.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact238 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic54 _ _ _ Shared01.fact242 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact239 : ¬(Finite (sp36)) :=
  propLogic54 _ _ _ Shared01.fact206 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact240 : ¬(Countable (sp36)) :=
  propLogic54 _ _ _ Shared01.fact203 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact241 : ¬(FirstCountableTopology (sp36)) :=
  propLogic55 _ _ _ Shared02.fact686 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact242 : ¬(SecondCountableTopology (sp36)) :=
  propLogic54 _ _ _ Shared01.fact220 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact243 : ¬(BaireSpace (sp36)) :=
  propLogic55 _ _ _ Shared01.fact243 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact244 : T0Space (sp36) :=
  propLogic63 _ _ _ Shared01.fact228 Shared02.fact731 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact245 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic55 _ _ _ fact56 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact246 : ¬(T1Space (sp55)) :=
  propLogic55 _ _ _ fact60 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact247 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic55 _ _ _ fact65 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact248 : ¬(T2Space (sp55)) :=
  propLogic55 _ _ _ fact68 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact249 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic55 _ _ _ fact59 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact250 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic55 _ _ _ fact64 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact251 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic55 _ _ _ fact77 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact252 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic55 _ _ _ fact82 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact253 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic55 _ _ _ fact85 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact254 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic55 _ _ _ fact89 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact255 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic55 _ _ _ fact88 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact256 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic63 _ _ _ Shared01.fact586 fact75 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact257 : ¬(CompactSpace (sp55)) :=
  propLogic55 _ _ _ fact96 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact258 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic55 _ _ _ fact76 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact259 : ¬(PrespectralSpace (sp55)) :=
  propLogic55 _ _ _ fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact260 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem fact261 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic63 _ _ _ Shared01.fact896 fact260 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic55 _ _ _ fact106 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic55 _ _ _ fact110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact264 : ¬(Finite (sp55)) :=
  propLogic55 _ _ _ fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact265 : ¬(Countable (sp55)) :=
  propLogic55 _ _ _ fact81 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact266 : ¬(FirstCountableTopology (sp55)) :=
  propLogic54 _ _ _ Shared01.fact891 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact267 : ¬(SecondCountableTopology (sp55)) :=
  propLogic54 _ _ _ Shared01.fact901 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact268 : ¬(BaireSpace (sp55)) :=
  propLogic55 _ _ _ fact120 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact269 : T0Space (sp55) :=
  propLogic63 _ _ _ Shared02.fact744 fact63 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact270 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic79 _ _ fact197 («conditional_rule.open-extension-t-d» (X := (sp52)))
private theorem fact271 : ¬(T1Space (sp31)) :=
  have h587 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h587
  have _h586 : Nonempty (sp52) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact272 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have h591 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h591
  have _h590 : Nonempty (sp52) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact273 : ¬(T2Space (sp31)) :=
  have h595 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h595
  have _h594 : Nonempty (sp52) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact274 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic79 _ _ fact201 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact275 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic79 _ _ fact202 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact276 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic79 _ _ fact203 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact277 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic79 _ _ fact204 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact278 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic69 _ _ fact205 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact279 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic79 _ _ fact206 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact280 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic79 _ _ fact207 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact281 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic79 _ _ fact208 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact282 : CompactSpace (sp31) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact283 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic79 _ _ fact210 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact284 : ¬(PrespectralSpace (sp31)) :=
  propLogic79 _ _ fact211 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact285 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic69 _ _ fact212 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact286 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic79 _ _ fact213 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact287 : ¬(ZeroDimensionalSpace (sp31)) :=
  have h625 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h625
  have _h624 : Nonempty (sp52) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact288 : ¬(Finite (sp31)) :=
  propLogic79 _ _ fact215 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact289 : ¬(Countable (sp31)) :=
  propLogic79 _ _ fact216 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact290 : ¬(FirstCountableTopology (sp31)) :=
  propLogic79 _ _ fact217 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact291 : ¬(SecondCountableTopology (sp31)) :=
  propLogic79 _ _ fact218 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact292 : ¬(BaireSpace (sp31)) :=
  propLogic79 _ _ fact219 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact293 : T0Space (sp31) :=
  propLogic69 _ _ fact220 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact294 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic79 _ _ fact221 («conditional_rule.open-extension-t-d» (X := (sp36)))
private theorem fact295 : ¬(T1Space (sp18)) :=
  have h644 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h644
  have h643 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h643
  have _h642 : Nonempty (sp36) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact296 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h649 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h649
  have h648 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h648
  have _h647 : Nonempty (sp36) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact297 : ¬(T2Space (sp18)) :=
  have h654 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h654
  have h653 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h653
  have _h652 : Nonempty (sp36) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact298 : TopologyByExample.DSpace (sp18) :=
  propLogic69 _ _ fact225 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact299 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic79 _ _ fact226 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact300 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic79 _ _ fact227 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact301 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic79 _ _ fact228 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact302 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic69 _ _ fact229 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact303 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic79 _ _ fact230 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact304 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic79 _ _ fact231 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact305 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic79 _ _ fact232 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact306 : CompactSpace (sp18) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact307 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic79 _ _ fact234 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact308 : ¬(PrespectralSpace (sp18)) :=
  propLogic79 _ _ fact235 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact309 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic69 _ _ fact236 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact310 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic79 _ _ fact237 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h685 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h685
  have h684 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h684
  have _h683 : Nonempty (sp36) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact312 : ¬(Finite (sp18)) :=
  propLogic79 _ _ fact239 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact313 : ¬(Countable (sp18)) :=
  propLogic79 _ _ fact240 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact314 : ¬(FirstCountableTopology (sp18)) :=
  propLogic79 _ _ fact241 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact315 : ¬(SecondCountableTopology (sp18)) :=
  propLogic79 _ _ fact242 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact316 : ¬(BaireSpace (sp18)) :=
  propLogic79 _ _ fact243 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact317 : T0Space (sp18) :=
  propLogic69 _ _ fact244 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact318 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic79 _ _ fact245 («conditional_rule.open-extension-t-d» (X := (sp55)))
private theorem fact319 : ¬(T1Space (sp35)) :=
  have h703 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h703
  have _h702 : Nonempty (sp55) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact320 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have h707 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h707
  have _h706 : Nonempty (sp55) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact321 : ¬(T2Space (sp35)) :=
  have h711 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h711
  have _h710 : Nonempty (sp55) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact322 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic79 _ _ fact249 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact323 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic79 _ _ fact250 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact324 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic79 _ _ fact251 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact325 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic79 _ _ fact252 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact326 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic79 _ _ fact253 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact327 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic79 _ _ fact254 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact328 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic79 _ _ fact255 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact329 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic69 _ _ fact256 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact330 : CompactSpace (sp35) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact331 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic79 _ _ fact258 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact332 : ¬(PrespectralSpace (sp35)) :=
  propLogic79 _ _ fact259 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact333 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic69 _ _ fact261 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact334 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic79 _ _ fact262 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact335 : ¬(ZeroDimensionalSpace (sp35)) :=
  have h741 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h741
  have _h740 : Nonempty (sp55) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact336 : ¬(Finite (sp35)) :=
  propLogic79 _ _ fact264 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact337 : ¬(Countable (sp35)) :=
  propLogic79 _ _ fact265 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact338 : ¬(FirstCountableTopology (sp35)) :=
  propLogic79 _ _ fact266 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact339 : ¬(SecondCountableTopology (sp35)) :=
  propLogic79 _ _ fact267 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact340 : ¬(BaireSpace (sp35)) :=
  propLogic79 _ _ fact268 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact341 : T0Space (sp35) :=
  propLogic69 _ _ fact269 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact342 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic54 _ _ _ Shared02.fact728 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(T1Space (sp28)) :=
  propLogic54 _ _ _ Shared01.fact245 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact344 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic54 _ _ _ Shared01.fact244 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact345 : ¬(T2Space (sp28)) :=
  propLogic54 _ _ _ Shared01.fact246 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact346 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic55 _ _ _ Shared01.fact1165 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact347 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic54 _ _ _ Shared02.fact725 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact348 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic54 _ _ _ Shared02.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact349 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic54 _ _ _ Shared02.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact350 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic63 _ _ _ Shared01.fact96 Shared01.fact1167 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact351 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic54 _ _ _ Shared02.fact692 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact352 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic54 _ _ _ Shared02.fact691 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact353 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic54 _ _ _ Shared02.fact697 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact354 : ¬(CompactSpace (sp28)) :=
  propLogic54 _ _ _ Shared02.fact715 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact355 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic54 _ _ _ Shared02.fact698 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact356 : ¬(PrespectralSpace (sp28)) :=
  propLogic54 _ _ _ Shared02.fact699 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact357 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic55 _ _ _ Shared01.fact1163 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact358 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic54 _ _ _ Shared02.fact716 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact359 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic54 _ _ _ Shared01.fact248 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact360 : ¬(Finite (sp28)) :=
  propLogic54 _ _ _ Shared02.fact711 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact361 : Countable (sp28) :=
  propLogic63 _ _ _ Shared02.fact689 Shared01.fact1164 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact362 : ¬(FirstCountableTopology (sp28)) :=
  propLogic54 _ _ _ Shared02.fact686 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact363 : ¬(SecondCountableTopology (sp28)) :=
  propLogic54 _ _ _ Shared02.fact690 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact364 : ¬(BaireSpace (sp28)) :=
  propLogic54 _ _ _ Shared01.fact243 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact365 : T0Space (sp28) :=
  propLogic63 _ _ _ Shared02.fact731 Shared01.fact1168 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact366 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact728 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact367 : ¬(T1Space (sp54)) :=
  propLogic44 _ _ _ Shared01.fact245 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact368 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic44 _ _ _ Shared01.fact244 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact369 : ¬(T2Space (sp54)) :=
  propLogic44 _ _ _ Shared01.fact246 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact370 : TopologyByExample.DSpace (sp54) :=
  propLogic64 _ _ _ Shared02.fact709 Shared03.fact746 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact371 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact725 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact372 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact373 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic44 _ _ _ Shared02.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact374 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact692 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact375 : ¬(CompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact715 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact376 : ¬(PrespectralSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact699 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact377 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact716 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic44 _ _ _ Shared01.fact248 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact379 : ¬(Finite (sp54)) :=
  propLogic44 _ _ _ Shared02.fact711 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact380 : Countable (sp54) :=
  propLogic64 _ _ _ Shared02.fact689 Shared03.fact744 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact381 : ¬(BaireSpace (sp54)) :=
  propLogic44 _ _ _ Shared01.fact243 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact382 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic79 _ _ fact342 («conditional_rule.open-extension-t-d» (X := (sp28)))
private theorem fact383 : ¬(T1Space (sp9)) :=
  have h839 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h839
  have _h838 : Nonempty (sp28) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact384 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have h843 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h843
  have _h842 : Nonempty (sp28) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact385 : ¬(T2Space (sp9)) :=
  have h847 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h847
  have _h846 : Nonempty (sp28) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact386 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic79 _ _ fact346 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact387 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic79 _ _ fact347 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact388 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic79 _ _ fact348 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact389 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic79 _ _ fact349 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact390 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic69 _ _ fact350 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact391 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic79 _ _ fact351 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact392 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic79 _ _ fact352 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact393 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic79 _ _ fact353 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact394 : CompactSpace (sp9) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact395 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic79 _ _ fact355 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact396 : ¬(PrespectralSpace (sp9)) :=
  propLogic79 _ _ fact356 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact397 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic79 _ _ fact357 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact398 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic79 _ _ fact358 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact399 : ¬(ZeroDimensionalSpace (sp9)) :=
  have h877 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h877
  have _h876 : Nonempty (sp28) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact400 : ¬(Finite (sp9)) :=
  propLogic79 _ _ fact360 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact401 : Countable (sp9) :=
  propLogic69 _ _ fact361 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact402 : ¬(FirstCountableTopology (sp9)) :=
  propLogic79 _ _ fact362 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact403 : ¬(SecondCountableTopology (sp9)) :=
  propLogic79 _ _ fact363 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact404 : ¬(BaireSpace (sp9)) :=
  propLogic79 _ _ fact364 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact405 : T0Space (sp9) :=
  propLogic69 _ _ fact365 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact406 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic79 _ _ fact366 («conditional_rule.open-extension-t-d» (X := (sp54)))
private theorem fact407 : ¬(T1Space (sp34)) :=
  have h895 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h895
  have _h894 : Nonempty (sp54) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact408 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have h899 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h899
  have _h898 : Nonempty (sp54) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact409 : ¬(T2Space (sp34)) :=
  have h903 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h903
  have _h902 : Nonempty (sp54) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact410 : TopologyByExample.DSpace (sp34) :=
  propLogic69 _ _ fact370 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact411 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic79 _ _ fact371 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact412 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic79 _ _ fact372 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact413 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic79 _ _ fact373 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact414 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic69 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact415 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic79 _ _ fact374 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact416 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic79 _ _ fact11 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact417 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic79 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact418 : CompactSpace (sp34) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact419 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic79 _ _ fact16 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact420 : ¬(PrespectralSpace (sp34)) :=
  propLogic79 _ _ fact376 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact421 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic79 _ _ fact19 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact422 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic79 _ _ fact377 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact423 : ¬(ZeroDimensionalSpace (sp34)) :=
  have h933 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h933
  have _h932 : Nonempty (sp54) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact424 : ¬(Finite (sp34)) :=
  propLogic79 _ _ fact379 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact425 : Countable (sp34) :=
  propLogic69 _ _ fact380 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact426 : ¬(FirstCountableTopology (sp34)) :=
  propLogic79 _ _ fact25 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact427 : ¬(SecondCountableTopology (sp34)) :=
  propLogic79 _ _ fact27 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact428 : ¬(BaireSpace (sp34)) :=
  propLogic79 _ _ fact381 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact429 : T0Space (sp34) :=
  propLogic69 _ _ fact30 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact430 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic55 _ _ _ Shared02.fact728 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact431 : ¬(T1Space (sp65)) :=
  propLogic55 _ _ _ Shared01.fact245 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact432 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic55 _ _ _ Shared01.fact244 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact433 : ¬(T2Space (sp65)) :=
  propLogic55 _ _ _ Shared01.fact246 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact434 : TopologyByExample.DSpace (sp65) :=
  propLogic63 _ _ _ Shared02.fact803 Shared02.fact709 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact435 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic55 _ _ _ Shared02.fact725 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact436 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic55 _ _ _ Shared02.fact726 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact437 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic55 _ _ _ Shared02.fact687 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact438 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic54 _ _ _ Shared02.fact812 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact439 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic55 _ _ _ Shared02.fact692 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact440 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic55 _ _ _ Shared02.fact691 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact441 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic55 _ _ _ Shared02.fact697 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact442 : ¬(CompactSpace (sp65)) :=
  propLogic55 _ _ _ Shared02.fact715 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact443 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic55 _ _ _ Shared02.fact698 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact444 : ¬(PrespectralSpace (sp65)) :=
  propLogic55 _ _ _ Shared02.fact699 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact445 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic63 _ _ _ Shared02.fact794 Shared01.fact80 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact446 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic55 _ _ _ Shared02.fact716 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact447 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic55 _ _ _ Shared01.fact248 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact448 : ¬(Finite (sp65)) :=
  propLogic55 _ _ _ Shared02.fact711 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact449 : Countable (sp65) :=
  propLogic63 _ _ _ Shared02.fact598 Shared02.fact689 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact450 : ¬(FirstCountableTopology (sp65)) :=
  propLogic55 _ _ _ Shared02.fact686 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact451 : ¬(SecondCountableTopology (sp65)) :=
  propLogic55 _ _ _ Shared02.fact690 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact452 : ¬(BaireSpace (sp65)) :=
  propLogic55 _ _ _ Shared01.fact243 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact453 : T0Space (sp65) :=
  propLogic63 _ _ _ Shared02.fact632 Shared02.fact731 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact454 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact728 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact455 : ¬(T1Space (sp53)) :=
  propLogic44 _ _ _ Shared01.fact245 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact456 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact244 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact457 : ¬(T2Space (sp53)) :=
  propLogic44 _ _ _ Shared01.fact246 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact458 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact504 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact459 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact725 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact460 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact461 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic44 _ _ _ Shared02.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact462 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic64 _ _ _ Shared01.fact96 Shared03.fact921 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact463 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact692 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact464 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact691 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact465 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact697 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact466 : ¬(CompactSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact715 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact467 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact698 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact468 : ¬(PrespectralSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact699 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact469 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic64 _ _ _ Shared01.fact80 Shared02.fact247 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact470 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact716 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact471 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact248 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact472 : ¬(Finite (sp53)) :=
  propLogic44 _ _ _ Shared02.fact711 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact473 : Countable (sp53) :=
  propLogic64 _ _ _ Shared02.fact689 Shared03.fact516 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact474 : ¬(FirstCountableTopology (sp53)) :=
  propLogic44 _ _ _ Shared02.fact686 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact475 : ¬(SecondCountableTopology (sp53)) :=
  propLogic44 _ _ _ Shared02.fact690 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact476 : ¬(BaireSpace (sp53)) :=
  propLogic44 _ _ _ Shared01.fact243 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact477 : T0Space (sp53) :=
  propLogic64 _ _ _ Shared02.fact731 Shared03.fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact478 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic79 _ _ fact430 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact479 : ¬(T1Space (sp51)) :=
  have h1047 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1047
  have _h1046 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact480 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have h1051 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1051
  have _h1050 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact481 : ¬(T2Space (sp51)) :=
  have h1055 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1055
  have _h1054 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact482 : TopologyByExample.DSpace (sp51) :=
  propLogic69 _ _ fact434 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact483 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic79 _ _ fact435 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact484 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic79 _ _ fact436 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact485 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic79 _ _ fact437 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact486 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic79 _ _ fact438 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact487 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic79 _ _ fact439 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact488 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic79 _ _ fact440 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact489 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic79 _ _ fact441 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact490 : CompactSpace (sp51) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact491 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic79 _ _ fact443 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact492 : ¬(PrespectralSpace (sp51)) :=
  propLogic79 _ _ fact444 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact493 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic69 _ _ fact445 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic79 _ _ fact446 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact495 : ¬(ZeroDimensionalSpace (sp51)) :=
  have h1085 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1085
  have _h1084 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact496 : ¬(Finite (sp51)) :=
  propLogic79 _ _ fact448 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact497 : Countable (sp51) :=
  propLogic69 _ _ fact449 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact498 : ¬(FirstCountableTopology (sp51)) :=
  propLogic79 _ _ fact450 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact499 : ¬(SecondCountableTopology (sp51)) :=
  propLogic79 _ _ fact451 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact500 : ¬(BaireSpace (sp51)) :=
  propLogic79 _ _ fact452 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact501 : T0Space (sp51) :=
  propLogic69 _ _ fact453 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact502 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic79 _ _ fact454 («conditional_rule.open-extension-t-d» (X := (sp53)))
private theorem fact503 : ¬(T1Space (sp33)) :=
  have h1103 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1103
  have _h1102 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact504 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have h1107 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1107
  have _h1106 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact505 : ¬(T2Space (sp33)) :=
  have h1111 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1111
  have _h1110 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact506 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic79 _ _ fact458 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact507 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic79 _ _ fact459 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact508 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic79 _ _ fact460 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact509 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic79 _ _ fact461 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact510 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic69 _ _ fact462 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact511 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic79 _ _ fact463 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact512 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic79 _ _ fact464 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact513 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic79 _ _ fact465 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact514 : CompactSpace (sp33) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact515 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic79 _ _ fact467 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact516 : ¬(PrespectralSpace (sp33)) :=
  propLogic79 _ _ fact468 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact517 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic69 _ _ fact469 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact518 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic79 _ _ fact470 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact519 : ¬(ZeroDimensionalSpace (sp33)) :=
  have h1141 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1141
  have _h1140 : Nonempty (sp53) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact520 : ¬(Finite (sp33)) :=
  propLogic79 _ _ fact472 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact521 : Countable (sp33) :=
  propLogic69 _ _ fact473 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact522 : ¬(FirstCountableTopology (sp33)) :=
  propLogic79 _ _ fact474 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact523 : ¬(SecondCountableTopology (sp33)) :=
  propLogic79 _ _ fact475 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact524 : ¬(BaireSpace (sp33)) :=
  propLogic79 _ _ fact476 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact525 : T0Space (sp33) :=
  propLogic69 _ _ fact477 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact526 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic79 _ _ Shared02.fact728 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact527 : ¬(T1Space (sp61)) :=
  have _h1158 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact528 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1161 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact529 : ¬(T2Space (sp61)) :=
  have _h1164 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact530 : TopologyByExample.DSpace (sp61) :=
  propLogic69 _ _ Shared02.fact709 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact531 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic79 _ _ Shared02.fact725 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact532 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic79 _ _ Shared02.fact726 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact533 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic79 _ _ Shared02.fact687 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact534 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic69 _ _ Shared01.fact96 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact535 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic79 _ _ Shared02.fact692 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact536 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic79 _ _ Shared02.fact691 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact537 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic79 _ _ Shared02.fact697 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact538 : CompactSpace (sp61) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact539 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic79 _ _ Shared02.fact698 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact540 : ¬(PrespectralSpace (sp61)) :=
  propLogic79 _ _ Shared02.fact699 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact541 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic69 _ _ Shared01.fact80 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact542 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic79 _ _ Shared02.fact716 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact543 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1193 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact544 : ¬(Finite (sp61)) :=
  propLogic79 _ _ Shared02.fact711 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact545 : Countable (sp61) :=
  propLogic69 _ _ Shared02.fact689 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact546 : ¬(FirstCountableTopology (sp61)) :=
  propLogic79 _ _ Shared02.fact686 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact547 : ¬(SecondCountableTopology (sp61)) :=
  propLogic79 _ _ Shared02.fact690 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact548 : ¬(BaireSpace (sp61)) :=
  propLogic79 _ _ Shared01.fact243 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact549 : T0Space (sp61) :=
  propLogic69 _ _ Shared02.fact731 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact550 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic55 _ _ _ fact57 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact551 : ¬(T1Space (sp44)) :=
  propLogic55 _ _ _ fact61 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact552 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic55 _ _ _ fact66 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact553 : ¬(T2Space (sp44)) :=
  propLogic55 _ _ _ fact69 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact554 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic55 _ _ _ fact71 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact555 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic55 _ _ _ fact73 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact556 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic55 _ _ _ fact78 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact557 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic54 _ _ _ Shared03.fact128 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact558 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic54 _ _ _ Shared03.fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact559 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic54 _ _ _ Shared03.fact135 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact560 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic54 _ _ _ Shared03.fact137 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact561 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic63 _ _ _ Shared03.fact143 fact94 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact562 : ¬(CompactSpace (sp44)) :=
  propLogic54 _ _ _ Shared03.fact139 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact563 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic55 _ _ _ fact99 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact564 : ¬(PrespectralSpace (sp44)) :=
  propLogic54 _ _ _ Shared03.fact134 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact565 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic55 _ _ _ fact104 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact566 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic54 _ _ _ Shared03.fact149 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact567 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic54 _ _ _ Shared03.fact133 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact568 : ¬(Finite (sp44)) :=
  propLogic54 _ _ _ Shared03.fact147 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact569 : ¬(Countable (sp44)) :=
  propLogic54 _ _ _ Shared03.fact146 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact570 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact571 : FirstCountableTopology (sp59) :=
  propLogic26 _ _ _ Shared02.fact991 fact570 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact572 : FirstCountableTopology (sp44) :=
  propLogic63 _ _ _ Shared03.fact148 fact571 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact573 : ¬(SecondCountableTopology (sp44)) :=
  propLogic54 _ _ _ Shared03.fact151 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact574 : ¬(BaireSpace (sp44)) :=
  propLogic55 _ _ _ fact121 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact575 : T0Space (sp44) :=
  propLogic63 _ _ _ Shared03.fact152 fact123 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact576 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic79 _ _ fact550 («conditional_rule.open-extension-t-d» (X := (sp44)))
private theorem fact577 : ¬(T1Space (sp23)) :=
  have h1263 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1263
  have _h1262 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact578 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have h1267 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1267
  have _h1266 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact579 : ¬(T2Space (sp23)) :=
  have h1271 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1271
  have _h1270 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact580 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic79 _ _ fact554 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact581 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic79 _ _ fact555 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact582 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic79 _ _ fact556 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic79 _ _ fact557 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic79 _ _ fact558 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact585 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic79 _ _ fact559 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic79 _ _ fact560 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact587 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic69 _ _ fact561 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact588 : CompactSpace (sp23) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact589 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic79 _ _ fact563 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact590 : ¬(PrespectralSpace (sp23)) :=
  propLogic79 _ _ fact564 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact591 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic79 _ _ fact565 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic79 _ _ fact566 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact593 : ¬(ZeroDimensionalSpace (sp23)) :=
  have h1301 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1301
  have _h1300 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact594 : ¬(Finite (sp23)) :=
  propLogic79 _ _ fact568 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact595 : ¬(Countable (sp23)) :=
  propLogic79 _ _ fact569 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact596 : FirstCountableTopology (sp23) :=
  propLogic69 _ _ fact572 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact597 : ¬(SecondCountableTopology (sp23)) :=
  propLogic79 _ _ fact573 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact598 : ¬(BaireSpace (sp23)) :=
  propLogic79 _ _ fact574 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact599 : T0Space (sp23) :=
  propLogic69 _ _ fact575 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact600 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic55 _ _ _ Shared03.fact631 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : ¬(T1Space (sp15)) :=
  propLogic55 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic55 _ _ _ Shared03.fact624 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : ¬(T2Space (sp15)) :=
  propLogic55 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : TopologyByExample.DSpace (sp15) :=
  propLogic63 _ _ _ Shared00.fact585 Shared03.fact615 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic55 _ _ _ Shared03.fact638 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact606 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic55 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic55 _ _ _ Shared03.fact590 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic55 _ _ _ Shared03.fact628 («conditional_rule.sum-scott» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact609 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic55 _ _ _ Shared03.fact597 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact610 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic55 _ _ _ Shared03.fact603 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact611 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic63 _ _ _ Shared00.fact580 Shared03.fact613 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact612 : CompactSpace (sp15) :=
  propLogic63 _ _ _ Shared00.fact565 Shared03.fact608 («conditional_rule.sum-compact» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact613 : LocallyCompactSpace (sp15) :=
  propLogic63 _ _ _ Shared00.fact588 Shared03.fact625 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact614 : ¬(PrespectralSpace (sp15)) :=
  propLogic54 _ _ _ Shared00.fact575 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact615 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic54 _ _ _ Shared00.fact563 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic54 _ _ _ Shared00.fact589 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact617 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic55 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact618 : ¬(Finite (sp15)) :=
  propLogic55 _ _ _ Shared03.fact619 («conditional_rule.sum-finite» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact619 : ¬(Countable (sp15)) :=
  propLogic54 _ _ _ Shared00.fact581 («conditional_rule.sum-countable» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact620 : FirstCountableTopology (sp15) :=
  propLogic63 _ _ _ Shared00.fact587 Shared03.fact622 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact621 : ¬(SecondCountableTopology (sp15)) :=
  propLogic54 _ _ _ Shared00.fact592 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact622 : ¬(BaireSpace (sp15)) :=
  propLogic55 _ _ _ Shared03.fact602 («conditional_rule.sum-baire» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact623 : T0Space (sp15) :=
  propLogic63 _ _ _ Shared00.fact594 Shared03.fact633 («conditional_rule.sum-t0» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact624 : TopologyByExample.TDSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact131 Shared01.fact565 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact625 : ¬(T1Space (sp40)) :=
  propLogic66 _ _ _ Shared01.fact568 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact626 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact558 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact627 : ¬(T2Space (sp40)) :=
  propLogic66 _ _ _ Shared01.fact569 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact628 : TopologyByExample.DSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact150 Shared01.fact555 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact629 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact570 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact630 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact564 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact631 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic67 _ _ _ Shared02.fact130 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact632 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact156 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact633 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact133 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact634 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact132 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact635 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact149 Shared01.fact552 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact636 : CompactSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact134 Shared01.fact550 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact637 : LocallyCompactSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact148 Shared01.fact559 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact638 : ¬(PrespectralSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact147 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact639 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact549 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact640 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact155 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact641 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact642 : ¬(Finite (sp40)) :=
  propLogic67 _ _ _ Shared02.fact152 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact643 : ¬(Countable (sp40)) :=
  propLogic67 _ _ _ Shared02.fact128 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact644 : FirstCountableTopology (sp40) :=
  propLogic65 _ _ _ Shared02.fact153 Shared01.fact557 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact645 : ¬(SecondCountableTopology (sp40)) :=
  propLogic67 _ _ _ Shared02.fact151 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact646 : ¬(BaireSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact547 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact647 : T0Space (sp40) :=
  propLogic65 _ _ _ Shared02.fact157 Shared01.fact566 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact648 : T1Space (sp46) :=
  propLogic65 _ _ _ Shared02.fact124 Shared02.fact551 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact649 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic66 _ _ _ Shared02.fact543 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact650 : ¬(T2Space (sp46)) :=
  propLogic66 _ _ _ Shared02.fact552 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact651 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic67 _ _ _ Shared02.fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact652 : ¬(BaireSpace (sp46)) :=
  propLogic66 _ _ _ Shared02.fact532 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact653 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic55 _ _ _ fact56 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact654 : ¬(T1Space (sp63)) :=
  propLogic55 _ _ _ fact60 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact655 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic55 _ _ _ fact65 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact656 : ¬(T2Space (sp63)) :=
  propLogic55 _ _ _ fact68 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact657 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic55 _ _ _ fact59 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact658 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic55 _ _ _ fact64 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact659 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic55 _ _ _ fact77 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact660 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic55 _ _ _ fact82 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact661 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic55 _ _ _ fact85 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact662 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic55 _ _ _ fact89 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact663 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic55 _ _ _ fact88 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact664 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic63 _ _ _ Shared03.fact143 fact75 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact665 : ¬(CompactSpace (sp63)) :=
  propLogic55 _ _ _ fact96 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact666 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic55 _ _ _ fact76 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact667 : ¬(PrespectralSpace (sp63)) :=
  propLogic55 _ _ _ fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact668 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic63 _ _ _ Shared03.fact138 fact260 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic55 _ _ _ fact106 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic55 _ _ _ fact110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact671 : ¬(Finite (sp63)) :=
  propLogic55 _ _ _ fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact672 : ¬(Countable (sp63)) :=
  propLogic55 _ _ _ fact81 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact673 : FirstCountableTopology (sp63) :=
  propLogic63 _ _ _ Shared03.fact148 fact570 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact674 : ¬(SecondCountableTopology (sp63)) :=
  propLogic54 _ _ _ Shared03.fact151 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact675 : ¬(BaireSpace (sp63)) :=
  propLogic55 _ _ _ fact120 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact676 : T0Space (sp63) :=
  propLogic63 _ _ _ Shared03.fact152 fact63 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact677 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic79 _ _ fact653 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact678 : ¬(T1Space (sp45)) :=
  have h1473 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1473
  have _h1472 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact679 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have h1477 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1477
  have _h1476 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact680 : ¬(T2Space (sp45)) :=
  have h1481 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1481
  have _h1480 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact681 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic79 _ _ fact657 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact682 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic79 _ _ fact658 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact683 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic79 _ _ fact659 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact684 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic79 _ _ fact660 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact685 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic79 _ _ fact661 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact686 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic79 _ _ fact662 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact687 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic79 _ _ fact663 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact688 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic69 _ _ fact664 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact689 : CompactSpace (sp45) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact690 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic79 _ _ fact666 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact691 : ¬(PrespectralSpace (sp45)) :=
  propLogic79 _ _ fact667 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact692 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic69 _ _ fact668 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact693 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic79 _ _ fact669 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact694 : ¬(ZeroDimensionalSpace (sp45)) :=
  have h1511 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1511
  have _h1510 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact695 : ¬(Finite (sp45)) :=
  propLogic79 _ _ fact671 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact696 : ¬(Countable (sp45)) :=
  propLogic79 _ _ fact672 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact697 : FirstCountableTopology (sp45) :=
  propLogic69 _ _ fact673 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact698 : ¬(SecondCountableTopology (sp45)) :=
  propLogic79 _ _ fact674 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact699 : ¬(BaireSpace (sp45)) :=
  propLogic79 _ _ fact675 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact700 : T0Space (sp45) :=
  propLogic69 _ _ fact676 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact701 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic66 _ _ _ Shared03.fact631 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : ¬(T1Space (sp47)) :=
  propLogic66 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic66 _ _ _ Shared03.fact624 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : ¬(T2Space (sp47)) :=
  propLogic66 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact705 : TopologyByExample.DSpace (sp47) :=
  propLogic65 _ _ _ Shared02.fact150 Shared03.fact615 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact706 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic66 _ _ _ Shared03.fact638 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact707 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic66 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic67 _ _ _ Shared02.fact130 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact156 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact133 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact132 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic65 _ _ _ Shared02.fact149 Shared03.fact613 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : CompactSpace (sp47) :=
  propLogic65 _ _ _ Shared02.fact134 Shared03.fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : LocallyCompactSpace (sp47) :=
  propLogic65 _ _ _ Shared02.fact148 Shared03.fact625 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : ¬(PrespectralSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact147 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic65 _ _ _ Shared02.fact140 Shared03.fact606 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact155 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact719 : ¬(Finite (sp47)) :=
  propLogic67 _ _ _ Shared02.fact152 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact720 : ¬(Countable (sp47)) :=
  propLogic67 _ _ _ Shared02.fact128 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact721 : FirstCountableTopology (sp47) :=
  propLogic65 _ _ _ Shared02.fact153 Shared03.fact622 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact722 : ¬(SecondCountableTopology (sp47)) :=
  propLogic67 _ _ _ Shared02.fact151 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact723 : ¬(BaireSpace (sp47)) :=
  propLogic66 _ _ _ Shared03.fact602 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : T0Space (sp47) :=
  propLogic65 _ _ _ Shared02.fact157 Shared03.fact633 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact725 : TopologyByExample.TDSpace (sp64) :=
  propLogic63 _ _ _ Shared02.fact131 Shared03.fact626 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact726 : T1Space (sp64) :=
  propLogic63 _ _ _ Shared02.fact124 Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact727 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic55 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact728 : ¬(T2Space (sp64)) :=
  propLogic55 _ _ _ Shared03.fact636 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact729 : TopologyByExample.DSpace (sp64) :=
  propLogic63 _ _ _ Shared02.fact150 Shared03.fact592 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact730 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic55 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact731 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic55 _ _ _ Shared03.fact594 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact732 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic55 _ _ _ Shared03.fact589 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact733 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic55 _ _ _ Shared03.fact627 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact734 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic55 _ _ _ Shared03.fact596 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact735 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic55 _ _ _ Shared03.fact595 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact736 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic63 _ _ _ Shared02.fact149 Shared03.fact612 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact737 : CompactSpace (sp64) :=
  propLogic63 _ _ _ Shared02.fact134 Shared03.fact607 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact738 : LocallyCompactSpace (sp64) :=
  propLogic63 _ _ _ Shared02.fact148 Shared03.fact611 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact739 : ¬(PrespectralSpace (sp64)) :=
  propLogic54 _ _ _ Shared02.fact147 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact740 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic63 _ _ _ Shared02.fact140 Shared02.fact286 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact741 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic54 _ _ _ Shared02.fact155 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact742 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic55 _ _ _ Shared03.fact640 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : ¬(Finite (sp64)) :=
  propLogic55 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : ¬(Countable (sp64)) :=
  propLogic54 _ _ _ Shared02.fact128 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : FirstCountableTopology (sp64) :=
  propLogic63 _ _ _ Shared02.fact153 Shared03.fact621 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : ¬(SecondCountableTopology (sp64)) :=
  propLogic54 _ _ _ Shared02.fact151 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : ¬(BaireSpace (sp64)) :=
  propLogic55 _ _ _ Shared03.fact601 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : T0Space (sp64) :=
  propLogic63 _ _ _ Shared02.fact157 Shared03.fact632 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : SecondCountableTopology (sp59) :=
  propLogic26 _ _ _ Shared02.fact990 fact80 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact750 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic79 _ _ fact57 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact751 : ¬(T1Space (sp42)) :=
  have h1627 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1627
  have h1628 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1628
  have _h1626 : Nonempty (sp59) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have h1632 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1632
  have h1633 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1633
  have _h1631 : Nonempty (sp59) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact753 : ¬(T2Space (sp42)) :=
  have h1637 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1637
  have h1638 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1638
  have _h1636 : Nonempty (sp59) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact754 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic79 _ _ fact71 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact755 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic79 _ _ fact73 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact756 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic79 _ _ fact78 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact757 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic79 _ _ fact83 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic79 _ _ fact86 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic79 _ _ fact90 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic79 _ _ fact92 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic69 _ _ fact94 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact762 : CompactSpace (sp42) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact763 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic79 _ _ fact99 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact764 : ¬(PrespectralSpace (sp42)) :=
  propLogic79 _ _ fact102 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact765 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic79 _ _ fact104 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact766 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic79 _ _ fact107 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp42)) :=
  have h1668 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1668
  have h1669 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1669
  have _h1667 : Nonempty (sp59) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact768 : ¬(Finite (sp42)) :=
  propLogic79 _ _ fact114 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact769 : ¬(Countable (sp42)) :=
  propLogic79 _ _ fact116 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact770 : FirstCountableTopology (sp42) :=
  propLogic69 _ _ fact571 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact771 : SecondCountableTopology (sp42) :=
  propLogic69 _ _ fact749 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact772 : ¬(BaireSpace (sp42)) :=
  propLogic79 _ _ fact121 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact773 : T0Space (sp42) :=
  propLogic69 _ _ fact123 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact774 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic79 _ _ fact56 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact775 : ¬(T1Space (sp60)) :=
  have _h1686 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact776 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1689 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact777 : ¬(T2Space (sp60)) :=
  have _h1692 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact778 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic79 _ _ fact59 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact779 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic79 _ _ fact64 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact780 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic79 _ _ fact77 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact781 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic79 _ _ fact82 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact782 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic79 _ _ fact85 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact783 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic79 _ _ fact89 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact784 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic79 _ _ fact88 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact785 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic69 _ _ fact75 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact786 : CompactSpace (sp60) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact787 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic79 _ _ fact76 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact788 : ¬(PrespectralSpace (sp60)) :=
  propLogic79 _ _ fact101 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact789 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic69 _ _ fact260 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact790 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic79 _ _ fact106 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact791 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1721 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact792 : ¬(Finite (sp60)) :=
  propLogic79 _ _ fact113 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact793 : ¬(Countable (sp60)) :=
  propLogic79 _ _ fact81 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact794 : FirstCountableTopology (sp60) :=
  propLogic69 _ _ fact570 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact795 : SecondCountableTopology (sp60) :=
  propLogic69 _ _ fact80 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact796 : ¬(BaireSpace (sp60)) :=
  propLogic79 _ _ fact120 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact797 : T0Space (sp60) :=
  propLogic69 _ _ fact63 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact798 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic79 _ _ fact32 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact799 : ¬(T1Space (sp19)) :=
  have h1739 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1739
  have _h1738 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact800 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have h1743 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1743
  have _h1742 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact801 : ¬(T2Space (sp19)) :=
  have h1747 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1747
  have _h1746 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact802 : TopologyByExample.DSpace (sp19) :=
  propLogic69 _ _ fact36 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact803 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic79 _ _ fact37 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact804 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic79 _ _ fact38 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact805 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic93 _ _ fact39 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact806 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic112 _ _ _ fact40 fact36 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact807 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic79 _ _ fact41 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact808 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic79 _ _ fact42 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact809 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic79 _ _ fact43 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact810 : ¬(CompactSpace (sp19)) :=
  propLogic79 _ _ fact44 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact811 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic79 _ _ fact45 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact812 : ¬(PrespectralSpace (sp19)) :=
  propLogic79 _ _ fact46 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact813 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic79 _ _ fact47 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact814 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic79 _ _ fact48 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact815 : ¬(ZeroDimensionalSpace (sp19)) :=
  have h1777 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1777
  have _h1776 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact816 : ¬(Finite (sp19)) :=
  propLogic79 _ _ fact50 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact817 : ¬(Countable (sp19)) :=
  propLogic79 _ _ fact51 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact818 : ¬(FirstCountableTopology (sp19)) :=
  propLogic79 _ _ fact52 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact819 : ¬(SecondCountableTopology (sp19)) :=
  propLogic79 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact820 : BaireSpace (sp19) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact821 : T0Space (sp19) :=
  propLogic69 _ _ fact55 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact822 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic79 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact823 : ¬(T1Space (sp10)) :=
  have h1795 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1795
  have _h1794 : Nonempty (sp32) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact824 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have h1799 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1799
  have _h1798 : Nonempty (sp32) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact825 : ¬(T2Space (sp10)) :=
  have h1803 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1803
  have _h1802 : Nonempty (sp32) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact826 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic79 _ _ fact72 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact827 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic79 _ _ fact74 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact828 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic79 _ _ fact79 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact829 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic93 _ _ fact84 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact830 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic94 _ _ _ fact87 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact831 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic79 _ _ fact91 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact832 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic79 _ _ fact93 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact833 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic69 _ _ fact95 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact834 : ¬(CompactSpace (sp10)) :=
  propLogic79 _ _ fact98 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact835 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic79 _ _ fact100 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact836 : ¬(PrespectralSpace (sp10)) :=
  propLogic79 _ _ fact103 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact837 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic79 _ _ fact105 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact838 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic79 _ _ fact108 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact839 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h1833 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1833
  have _h1832 : Nonempty (sp32) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact840 : ¬(Finite (sp10)) :=
  propLogic79 _ _ fact115 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact841 : ¬(Countable (sp10)) :=
  propLogic79 _ _ fact117 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact842 : ¬(FirstCountableTopology (sp10)) :=
  propLogic79 _ _ fact118 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact843 : ¬(SecondCountableTopology (sp10)) :=
  propLogic79 _ _ fact119 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact844 : BaireSpace (sp10) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact845 : T0Space (sp10) :=
  propLogic69 _ _ fact124 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact846 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic38 _ _ Shared01.fact446 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact847 : ¬(T1Space (sp17)) :=
  propLogic1 _ _ fact846 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp17)))
private theorem fact848 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic38 _ _ Shared01.fact410 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact849 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic1 _ _ fact848 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp17)))
private theorem fact850 : TopologyByExample.PathPreconnectedSpace (sp17) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact851 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  have h1861 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1861
  have h1862 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1862
  have _h1860 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact852 : ¬(TopologyByExample.ArcConnectedSpace (sp17)) :=
  propLogic31 _ _ fact851 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact853 : ¬(T2Space (sp17)) :=
  propLogic21 _ _ _ fact850 fact852 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp17)))
private theorem fact854 : TopologyByExample.DSpace (sp17) :=
  propLogic27 _ _ Shared01.fact425 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact855 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic38 _ _ Shared01.fact451 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact856 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic38 _ _ Shared01.fact444 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact857 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic31 _ _ Shared01.fact403 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact858 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic95 _ _ _ Shared01.fact440 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact859 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic38 _ _ Shared01.fact405 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact860 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic38 _ _ Shared01.fact407 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact861 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic38 _ _ Shared01.fact415 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact862 : CompactSpace (sp17) :=
  propLogic27 _ _ Shared01.fact411 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact863 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic38 _ _ Shared01.fact431 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact864 : ¬(PrespectralSpace (sp17)) :=
  propLogic38 _ _ Shared01.fact413 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact865 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic38 _ _ Shared01.fact433 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact866 : LocallyPathConnectedSpace (sp17) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact867 : LocallyConnectedSpace (sp17) :=
  propLogic3 _ _ fact866 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp17)))
private theorem fact868 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact869 : CountablyCompactSpace (sp17) :=
  propLogic27 _ _ fact868 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact870 : ¬(FirstCountableTopology (sp17)) :=
  propLogic38 _ _ Shared01.fact429 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact871 : ¬(PerfectlyNormalSpace (sp17)) :=
  propLogic24 _ _ _ fact869 fact870 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp17)))
private theorem fact872 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic24 _ _ _ fact867 fact871 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp17)))
private theorem fact873 : ¬(Finite (sp17)) :=
  propLogic38 _ _ Shared01.fact427 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact874 : ¬(Countable (sp17)) :=
  propLogic38 _ _ Shared01.fact421 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact875 : ¬(SecondCountableTopology (sp17)) :=
  propLogic38 _ _ Shared01.fact442 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact876 : BaireSpace (sp17) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact877 : T0Space (sp17) :=
  propLogic27 _ _ Shared01.fact449 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact878 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic38 _ _ fact149 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact879 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact878 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact880 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic38 _ _ fact164 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic1 _ _ fact880 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact882 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp22)))
private theorem fact883 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp22)) :=
  have h1928 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1928
  have _h1927 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp43)))
private theorem fact884 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic31 _ _ fact883 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp22)))
private theorem fact885 : ¬(T2Space (sp4)) :=
  propLogic21 _ _ _ fact882 fact884 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact886 : TopologyByExample.DSpace (sp4) :=
  propLogic27 _ _ fact153 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact887 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic38 _ _ fact154 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact888 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic38 _ _ fact155 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact889 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic31 _ _ fact156 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact890 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic73 _ _ _ fact157 fact153 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact891 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic38 _ _ fact158 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact892 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic38 _ _ fact159 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact893 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic38 _ _ fact160 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact894 : CompactSpace (sp4) :=
  propLogic27 _ _ fact161 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact895 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic38 _ _ fact162 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact896 : ¬(PrespectralSpace (sp4)) :=
  propLogic38 _ _ fact163 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact897 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic38 _ _ fact165 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact898 : LocallyPathConnectedSpace (sp4) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp22)))
private theorem fact899 : LocallyConnectedSpace (sp4) :=
  propLogic3 _ _ fact898 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp4)))
private theorem fact900 : CountablyCompactSpace (sp22) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp43)))
private theorem fact901 : CountablyCompactSpace (sp4) :=
  propLogic27 _ _ fact900 («conditional_rule.closed-extension-countably-compact» (X := (sp22)))
private theorem fact902 : ¬(FirstCountableTopology (sp4)) :=
  propLogic38 _ _ fact169 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact903 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic24 _ _ _ fact901 fact902 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp4)))
private theorem fact904 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic24 _ _ _ fact899 fact903 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp4)))
private theorem fact905 : ¬(Finite (sp4)) :=
  propLogic38 _ _ fact167 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact906 : ¬(Countable (sp4)) :=
  propLogic38 _ _ fact168 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact907 : ¬(SecondCountableTopology (sp4)) :=
  propLogic38 _ _ fact170 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact908 : BaireSpace (sp4) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact909 : T0Space (sp4) :=
  propLogic27 _ _ fact172 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact910 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic38 _ _ fact173 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact911 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic38 _ _ fact177 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact912 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact911 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact913 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic38 _ _ fact188 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact914 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact913 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact915 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact916 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have h1996 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1996
  have _h1995 : Nonempty (sp32) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp32)))
private theorem fact917 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic31 _ _ fact916 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact918 : ¬(T2Space (sp1)) :=
  propLogic21 _ _ _ fact915 fact917 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact919 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic38 _ _ fact178 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact920 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic38 _ _ fact179 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact921 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic31 _ _ fact180 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact922 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic95 _ _ _ fact181 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact923 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic38 _ _ fact182 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact924 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic38 _ _ fact183 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact925 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic27 _ _ fact184 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact926 : CompactSpace (sp1) :=
  propLogic27 _ _ fact185 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact927 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic38 _ _ fact186 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact928 : ¬(PrespectralSpace (sp1)) :=
  propLogic38 _ _ fact187 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact929 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic38 _ _ fact189 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact930 : LocallyPathConnectedSpace (sp1) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact931 : LocallyConnectedSpace (sp1) :=
  propLogic3 _ _ fact930 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact932 : CountablyCompactSpace (sp14) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp32)))
private theorem fact933 : CountablyCompactSpace (sp1) :=
  propLogic27 _ _ fact932 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact934 : ¬(FirstCountableTopology (sp1)) :=
  propLogic38 _ _ fact193 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact935 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic24 _ _ _ fact933 fact934 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact936 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic24 _ _ _ fact931 fact935 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact937 : ¬(Finite (sp1)) :=
  propLogic38 _ _ fact191 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact938 : ¬(Countable (sp1)) :=
  propLogic38 _ _ fact192 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact939 : ¬(SecondCountableTopology (sp1)) :=
  propLogic38 _ _ fact194 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact940 : BaireSpace (sp1) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact941 : T0Space (sp1) :=
  propLogic27 _ _ fact196 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact942 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic79 _ _ fact221 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact943 : ¬(T1Space (sp13)) :=
  have h2051 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2051
  have h2050 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2050
  have _h2049 : Nonempty (sp36) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact944 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h2056 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2056
  have h2055 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2055
  have _h2054 : Nonempty (sp36) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact945 : ¬(T2Space (sp13)) :=
  have h2061 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2061
  have h2060 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2060
  have _h2059 : Nonempty (sp36) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact946 : TopologyByExample.DSpace (sp13) :=
  propLogic69 _ _ fact225 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact947 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic79 _ _ fact226 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact948 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic79 _ _ fact227 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact949 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic93 _ _ fact228 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact950 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic112 _ _ _ fact229 fact225 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact951 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic79 _ _ fact230 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact952 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic79 _ _ fact231 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact953 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic79 _ _ fact232 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact954 : ¬(CompactSpace (sp13)) :=
  propLogic79 _ _ fact233 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact955 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic79 _ _ fact234 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact956 : ¬(PrespectralSpace (sp13)) :=
  propLogic79 _ _ fact235 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact957 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic69 _ _ fact236 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact958 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic79 _ _ fact237 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact959 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h2092 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2092
  have h2091 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2091
  have _h2090 : Nonempty (sp36) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact960 : ¬(Finite (sp13)) :=
  propLogic79 _ _ fact239 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact961 : ¬(Countable (sp13)) :=
  propLogic79 _ _ fact240 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact962 : ¬(FirstCountableTopology (sp13)) :=
  propLogic79 _ _ fact241 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact963 : ¬(SecondCountableTopology (sp13)) :=
  propLogic79 _ _ fact242 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact964 : BaireSpace (sp13) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact965 : T0Space (sp13) :=
  propLogic69 _ _ fact244 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact966 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic79 _ _ fact245 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact967 : ¬(T1Space (sp30)) :=
  have h2110 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2110
  have _h2109 : Nonempty (sp55) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact968 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h2114 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2114
  have _h2113 : Nonempty (sp55) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact969 : ¬(T2Space (sp30)) :=
  have h2118 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2118
  have _h2117 : Nonempty (sp55) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact970 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic79 _ _ fact249 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact971 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic79 _ _ fact250 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact972 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic79 _ _ fact251 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact973 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic93 _ _ fact252 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact974 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic94 _ _ _ fact253 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact975 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic79 _ _ fact254 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact976 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic79 _ _ fact255 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact977 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic69 _ _ fact256 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact978 : ¬(CompactSpace (sp30)) :=
  propLogic79 _ _ fact257 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact979 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic79 _ _ fact258 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact980 : ¬(PrespectralSpace (sp30)) :=
  propLogic79 _ _ fact259 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact981 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic69 _ _ fact261 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact982 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic79 _ _ fact262 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact983 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h2148 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2148
  have _h2147 : Nonempty (sp55) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact984 : ¬(Finite (sp30)) :=
  propLogic79 _ _ fact264 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact985 : ¬(Countable (sp30)) :=
  propLogic79 _ _ fact265 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact986 : ¬(FirstCountableTopology (sp30)) :=
  propLogic79 _ _ fact266 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact987 : ¬(SecondCountableTopology (sp30)) :=
  propLogic79 _ _ fact267 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact988 : BaireSpace (sp30) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact989 : T0Space (sp30) :=
  propLogic69 _ _ fact269 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact990 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic38 _ _ fact294 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact991 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact990 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact992 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic38 _ _ fact299 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact993 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic0 _ _ fact992 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact994 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact995 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have h2177 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2177
  have h2176 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2176
  have _h2175 : Nonempty (sp36) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp36)))
private theorem fact996 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic31 _ _ fact995 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact997 : ¬(T2Space (sp3)) :=
  propLogic21 _ _ _ fact994 fact996 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact998 : TopologyByExample.DSpace (sp3) :=
  propLogic27 _ _ fact298 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact999 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic38 _ _ fact300 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic31 _ _ fact301 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1001 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic73 _ _ _ fact302 fact298 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1002 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic38 _ _ fact303 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic38 _ _ fact304 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1004 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic38 _ _ fact305 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1005 : CompactSpace (sp3) :=
  propLogic27 _ _ fact306 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1006 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic38 _ _ fact307 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1007 : ¬(PrespectralSpace (sp3)) :=
  propLogic38 _ _ fact308 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1008 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic27 _ _ fact309 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1009 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic38 _ _ fact310 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1010 : LocallyPathConnectedSpace (sp3) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp18)))
private theorem fact1011 : LocallyConnectedSpace (sp3) :=
  propLogic3 _ _ fact1010 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact1012 : CountablyCompactSpace (sp18) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp36)))
private theorem fact1013 : CountablyCompactSpace (sp3) :=
  propLogic27 _ _ fact1012 («conditional_rule.closed-extension-countably-compact» (X := (sp18)))
private theorem fact1014 : ¬(FirstCountableTopology (sp3)) :=
  propLogic38 _ _ fact314 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1015 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic24 _ _ _ fact1013 fact1014 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1016 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic24 _ _ _ fact1011 fact1015 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1017 : ¬(Finite (sp3)) :=
  propLogic38 _ _ fact312 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1018 : ¬(Countable (sp3)) :=
  propLogic38 _ _ fact313 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1019 : ¬(SecondCountableTopology (sp3)) :=
  propLogic38 _ _ fact315 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1020 : BaireSpace (sp3) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1021 : T0Space (sp3) :=
  propLogic27 _ _ fact317 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1022 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic38 _ _ fact318 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1023 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic38 _ _ fact322 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1024 : ¬(T1Space (sp12)) :=
  propLogic1 _ _ fact1023 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1025 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic38 _ _ fact323 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1026 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic0 _ _ fact1025 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp12)))
private theorem fact1027 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1028 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have h2245 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2245
  have _h2244 : Nonempty (sp55) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp55)))
private theorem fact1029 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic31 _ _ fact1028 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1030 : ¬(T2Space (sp12)) :=
  propLogic21 _ _ _ fact1027 fact1029 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1031 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic38 _ _ fact324 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1032 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic31 _ _ fact325 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1033 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic95 _ _ _ fact326 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1034 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic38 _ _ fact327 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1035 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic38 _ _ fact328 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1036 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic27 _ _ fact329 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1037 : CompactSpace (sp12) :=
  propLogic27 _ _ fact330 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1038 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic38 _ _ fact331 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1039 : ¬(PrespectralSpace (sp12)) :=
  propLogic38 _ _ fact332 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1040 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic27 _ _ fact333 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1041 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic38 _ _ fact334 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1042 : LocallyPathConnectedSpace (sp12) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1043 : LocallyConnectedSpace (sp12) :=
  propLogic3 _ _ fact1042 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1044 : CountablyCompactSpace (sp35) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp55)))
private theorem fact1045 : CountablyCompactSpace (sp12) :=
  propLogic27 _ _ fact1044 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1046 : ¬(FirstCountableTopology (sp12)) :=
  propLogic38 _ _ fact338 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1047 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic24 _ _ _ fact1045 fact1046 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1048 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic24 _ _ _ fact1043 fact1047 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1049 : ¬(Finite (sp12)) :=
  propLogic38 _ _ fact336 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1050 : ¬(Countable (sp12)) :=
  propLogic38 _ _ fact337 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1051 : ¬(SecondCountableTopology (sp12)) :=
  propLogic38 _ _ fact339 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1052 : BaireSpace (sp12) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1053 : T0Space (sp12) :=
  propLogic27 _ _ fact341 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1054 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact104 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1055 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic66 _ _ _ fact1054 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1056 : ¬(T1Space (sp6)) :=
  propLogic67 _ _ _ Shared02.fact677 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1057 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic67 _ _ _ Shared02.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1058 : ¬(T2Space (sp6)) :=
  propLogic67 _ _ _ Shared02.fact679 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1059 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic54 _ _ _ Shared03.fact705 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1060 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic66 _ _ _ fact1059 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1061 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact109 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1062 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic66 _ _ _ fact1061 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1063 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact102 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1064 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic66 _ _ _ fact1063 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1065 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic55 _ _ _ Shared01.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1066 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic66 _ _ _ fact1065 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1067 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic63 _ _ _ Shared03.fact990 Shared01.fact98 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1068 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact1166 fact1067 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1069 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact77 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1070 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic66 _ _ _ fact1069 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1071 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact79 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1072 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic66 _ _ _ fact1071 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1073 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact88 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1074 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic66 _ _ _ fact1073 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1075 : ¬(CompactSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1076 : ¬(CompactSpace (sp6)) :=
  propLogic66 _ _ _ fact1075 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1077 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact93 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1078 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic66 _ _ _ fact1077 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1079 : ¬(PrespectralSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact87 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1080 : ¬(PrespectralSpace (sp6)) :=
  propLogic66 _ _ _ fact1079 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1081 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic67 _ _ _ Shared03.fact735 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1082 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic67 _ _ _ Shared03.fact755 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1083 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic67 _ _ _ Shared02.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1084 : ¬(Finite (sp6)) :=
  propLogic67 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1085 : Countable (sp57) :=
  propLogic27 _ _ Shared02.fact689 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1086 : Countable (sp25) :=
  propLogic63 _ _ _ Shared03.fact711 fact1085 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1087 : Countable (sp6) :=
  propLogic65 _ _ _ Shared03.fact744 fact1086 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1088 : ¬(FirstCountableTopology (sp25)) :=
  propLogic55 _ _ _ Shared01.fact91 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1089 : ¬(FirstCountableTopology (sp6)) :=
  propLogic66 _ _ _ fact1088 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1090 : ¬(SecondCountableTopology (sp25)) :=
  propLogic55 _ _ _ Shared01.fact99 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1091 : ¬(SecondCountableTopology (sp6)) :=
  propLogic66 _ _ _ fact1090 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1092 : BaireSpace (sp25) :=
  propLogic63 _ _ _ Shared03.fact702 Shared01.fact78 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1093 : BaireSpace (sp6) :=
  propLogic65 _ _ _ Shared03.fact731 fact1092 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1094 : T0Space (sp25) :=
  propLogic63 _ _ _ Shared03.fact714 Shared01.fact106 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1095 : T0Space (sp6) :=
  propLogic65 _ _ _ Shared03.fact763 fact1094 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1096 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic79 _ _ fact366 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1097 : ¬(T1Space (sp29)) :=
  have h2383 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2383
  have _h2382 : Nonempty (sp54) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1098 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have h2387 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2387
  have _h2386 : Nonempty (sp54) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1099 : ¬(T2Space (sp29)) :=
  have h2391 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2391
  have _h2390 : Nonempty (sp54) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1100 : TopologyByExample.DSpace (sp29) :=
  propLogic69 _ _ fact370 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1101 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic79 _ _ fact371 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1102 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic79 _ _ fact372 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1103 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic93 _ _ fact373 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1104 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic112 _ _ _ fact8 fact370 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1105 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic79 _ _ fact374 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1106 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic79 _ _ fact11 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1107 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic79 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1108 : ¬(CompactSpace (sp29)) :=
  propLogic79 _ _ fact375 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1109 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic79 _ _ fact16 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1110 : ¬(PrespectralSpace (sp29)) :=
  propLogic79 _ _ fact376 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1111 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic79 _ _ fact19 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1112 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic79 _ _ fact377 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1113 : ¬(ZeroDimensionalSpace (sp29)) :=
  have h2421 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2421
  have _h2420 : Nonempty (sp54) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1114 : ¬(Finite (sp29)) :=
  propLogic79 _ _ fact379 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1115 : Countable (sp29) :=
  propLogic69 _ _ fact380 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1116 : ¬(FirstCountableTopology (sp29)) :=
  propLogic79 _ _ fact25 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1117 : ¬(SecondCountableTopology (sp29)) :=
  propLogic79 _ _ fact27 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1118 : BaireSpace (sp29) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1119 : T0Space (sp29) :=
  propLogic69 _ _ fact30 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1120 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic79 _ _ fact1055 («conditional_rule.open-extension-t-d» (X := (sp6)))
private theorem fact1121 : ¬(T1Space (sp0)) :=
  have h2439 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2439
  have _h2438 : Nonempty (sp6) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp6)))
private theorem fact1122 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have h2443 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2443
  have _h2442 : Nonempty (sp6) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp6)))
private theorem fact1123 : ¬(T2Space (sp0)) :=
  have h2447 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2447
  have _h2446 : Nonempty (sp6) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp6)))
private theorem fact1124 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic79 _ _ fact1060 («conditional_rule.open-extension-d-space» (X := (sp6)))
private theorem fact1125 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic79 _ _ fact1062 («conditional_rule.open-extension-well-filtered» (X := (sp6)))
private theorem fact1126 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic79 _ _ fact1064 («conditional_rule.open-extension-sober» (X := (sp6)))
private theorem fact1127 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic79 _ _ fact1066 («conditional_rule.open-extension-alexandrov» (X := (sp6)))
private theorem fact1128 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic69 _ _ fact1068 («conditional_rule.open-extension-scott» (X := (sp6)))
private theorem fact1129 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic79 _ _ fact1070 («conditional_rule.open-extension-b-space» (X := (sp6)))
private theorem fact1130 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic79 _ _ fact1072 («conditional_rule.open-extension-c-space» (X := (sp6)))
private theorem fact1131 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic79 _ _ fact1074 («conditional_rule.open-extension-core-compact» (X := (sp6)))
private theorem fact1132 : CompactSpace (sp0) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp6)))
private theorem fact1133 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic79 _ _ fact1078 («conditional_rule.open-extension-locally-compact» (X := (sp6)))
private theorem fact1134 : ¬(PrespectralSpace (sp0)) :=
  propLogic79 _ _ fact1080 («conditional_rule.open-extension-compact-open-basis» (X := (sp6)))
private theorem fact1135 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic79 _ _ fact1081 («conditional_rule.open-extension-coherent» (X := (sp6)))
private theorem fact1136 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic79 _ _ fact1082 («conditional_rule.open-extension-noetherian» (X := (sp6)))
private theorem fact1137 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h2477 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2477
  have _h2476 : Nonempty (sp6) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1138 : ¬(Finite (sp0)) :=
  propLogic79 _ _ fact1084 («conditional_rule.open-extension-finite» (X := (sp6)))
private theorem fact1139 : Countable (sp0) :=
  propLogic69 _ _ fact1087 («conditional_rule.open-extension-countable» (X := (sp6)))
private theorem fact1140 : ¬(FirstCountableTopology (sp0)) :=
  propLogic79 _ _ fact1089 («conditional_rule.open-extension-first-countable» (X := (sp6)))
private theorem fact1141 : ¬(SecondCountableTopology (sp0)) :=
  propLogic79 _ _ fact1091 («conditional_rule.open-extension-second-countable» (X := (sp6)))
private theorem fact1142 : BaireSpace (sp0) :=
  propLogic69 _ _ fact1093 («conditional_rule.open-extension-baire» (X := (sp6)))
private theorem fact1143 : T0Space (sp0) :=
  propLogic69 _ _ fact1095 («conditional_rule.open-extension-t0» (X := (sp6)))
private theorem fact1144 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic38 _ _ fact406 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1145 : ¬(T1Space (sp11)) :=
  propLogic1 _ _ fact1144 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1146 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic38 _ _ fact421 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1147 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic1 _ _ fact1146 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1148 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp34)))
private theorem fact1149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp34)) :=
  have h2505 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2505
  have _h2504 : Nonempty (sp54) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp54)))
private theorem fact1150 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic31 _ _ fact1149 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp34)))
private theorem fact1151 : ¬(T2Space (sp11)) :=
  propLogic21 _ _ _ fact1148 fact1150 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1152 : TopologyByExample.DSpace (sp11) :=
  propLogic27 _ _ fact410 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1153 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic38 _ _ fact411 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1154 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic38 _ _ fact412 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1155 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic31 _ _ fact413 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1156 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic73 _ _ _ fact414 fact410 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1157 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic38 _ _ fact415 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1158 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic38 _ _ fact416 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1159 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic38 _ _ fact417 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1160 : CompactSpace (sp11) :=
  propLogic27 _ _ fact418 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1161 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic38 _ _ fact419 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1162 : ¬(PrespectralSpace (sp11)) :=
  propLogic38 _ _ fact420 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1163 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic38 _ _ fact422 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1164 : LocallyPathConnectedSpace (sp11) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp34)))
private theorem fact1165 : LocallyConnectedSpace (sp11) :=
  propLogic3 _ _ fact1164 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1166 : CountablyCompactSpace (sp34) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp54)))
private theorem fact1167 : CountablyCompactSpace (sp11) :=
  propLogic27 _ _ fact1166 («conditional_rule.closed-extension-countably-compact» (X := (sp34)))
private theorem fact1168 : ¬(FirstCountableTopology (sp11)) :=
  propLogic38 _ _ fact426 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1169 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic24 _ _ _ fact1167 fact1168 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1170 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic24 _ _ _ fact1165 fact1169 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1171 : ¬(Finite (sp11)) :=
  propLogic38 _ _ fact424 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1172 : Countable (sp11) :=
  propLogic27 _ _ fact425 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1173 : ¬(SecondCountableTopology (sp11)) :=
  propLogic38 _ _ fact427 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1174 : BaireSpace (sp11) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1175 : T0Space (sp11) :=
  propLogic27 _ _ fact429 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1176 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic79 _ _ fact430 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1177 : ¬(T1Space (sp50)) :=
  have h2561 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2561
  have _h2560 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1178 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have h2565 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2565
  have _h2564 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1179 : ¬(T2Space (sp50)) :=
  have h2569 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2569
  have _h2568 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1180 : TopologyByExample.DSpace (sp50) :=
  propLogic69 _ _ fact434 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1181 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic79 _ _ fact435 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1182 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic79 _ _ fact436 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1183 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic93 _ _ fact437 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1184 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic94 _ _ _ fact438 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1185 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic79 _ _ fact439 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1186 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic79 _ _ fact440 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1187 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic79 _ _ fact441 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1188 : ¬(CompactSpace (sp50)) :=
  propLogic79 _ _ fact442 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1189 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic79 _ _ fact443 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1190 : ¬(PrespectralSpace (sp50)) :=
  propLogic79 _ _ fact444 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1191 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic69 _ _ fact445 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1192 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic79 _ _ fact446 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1193 : ¬(ZeroDimensionalSpace (sp50)) :=
  have h2599 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2599
  have _h2598 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1194 : ¬(Finite (sp50)) :=
  propLogic79 _ _ fact448 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1195 : Countable (sp50) :=
  propLogic69 _ _ fact449 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1196 : ¬(FirstCountableTopology (sp50)) :=
  propLogic79 _ _ fact450 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1197 : ¬(SecondCountableTopology (sp50)) :=
  propLogic79 _ _ fact451 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1198 : BaireSpace (sp50) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1199 : T0Space (sp50) :=
  propLogic69 _ _ fact453 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1200 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1201 : T2Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1200 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1202 : T1Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1201 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1203 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1202 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1204 : TopologyByExample.TDSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact27 fact1203 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1205 : T1Space (sp62) :=
  propLogic64 _ _ _ Shared00.fact23 fact1202 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1206 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1201 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1207 : TopologyByExample.KCSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact13 fact1206 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1208 : T2Space (sp62) :=
  propLogic64 _ _ _ Shared00.fact12 fact1201 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1209 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1202 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1210 : TopologyByExample.DSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact24 fact1209 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1211 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1206 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1212 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact29 fact1211 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1213 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1201 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1214 : TopologyByExample.SoberSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact21 fact1213 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1215 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic44 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1216 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic44 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1217 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic44 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1218 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic44 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1219 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic44 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1220 : ¬(CompactSpace (sp62)) :=
  propLogic44 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1221 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic44 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1222 : ¬(PrespectralSpace (sp62)) :=
  propLogic44 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1223 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1206 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1224 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact14 fact1223 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1225 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic44 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1226 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1227 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1228 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1227 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1229 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1228 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1230 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic41 _ _ _ fact1229 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1231 : ¬(Finite (sp62)) :=
  propLogic44 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1232 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1233 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1234 : Countable TopologyByExample.IrregularLattice :=
  propLogic26 _ _ _ fact1232 fact1233 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1235 : Countable (sp62) :=
  propLogic64 _ _ _ Shared00.fact3 fact1234 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1236 : ¬(FirstCountableTopology (sp62)) :=
  propLogic44 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1237 : ¬(SecondCountableTopology (sp62)) :=
  propLogic44 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1238 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1233 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1239 : BaireSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact8 fact1238 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1240 : T0Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1233 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1241 : T0Space (sp62) :=
  propLogic64 _ _ _ Shared00.fact10 fact1240 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1242 : ¬(T1Space (sp25)) :=
  propLogic55 _ _ _ Shared01.fact107 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1243 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact92 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1244 : ¬(T2Space (sp25)) :=
  propLogic55 _ _ _ Shared01.fact108 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1245 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic63 _ _ _ Shared03.fact975 Shared01.fact81 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1246 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact95 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1247 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic55 _ _ _ Shared01.fact110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1248 : ¬(Finite (sp25)) :=
  propLogic55 _ _ _ Shared01.fact90 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1249 : TopologyByExample.DSpace (sp57) :=
  propLogic27 _ _ Shared02.fact709 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1250 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic38 _ _ fact478 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1251 : ¬(T1Space (sp26)) :=
  propLogic1 _ _ fact1250 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp26)))
private theorem fact1252 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic38 _ _ fact483 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1253 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic0 _ _ fact1252 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp26)))
private theorem fact1254 : TopologyByExample.PathPreconnectedSpace (sp26) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp51)))
private theorem fact1255 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp51)) :=
  have h2719 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2719
  have _h2718 : Nonempty (sp65) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1256 : ¬(TopologyByExample.ArcConnectedSpace (sp26)) :=
  propLogic31 _ _ fact1255 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp51)))
private theorem fact1257 : ¬(T2Space (sp26)) :=
  propLogic21 _ _ _ fact1254 fact1256 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp26)))
private theorem fact1258 : TopologyByExample.DSpace (sp26) :=
  propLogic27 _ _ fact482 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1259 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic38 _ _ fact484 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1260 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic31 _ _ fact485 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1261 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic95 _ _ _ fact486 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1262 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic38 _ _ fact487 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1263 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic38 _ _ fact488 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1264 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic38 _ _ fact489 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1265 : CompactSpace (sp26) :=
  propLogic27 _ _ fact490 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1266 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic38 _ _ fact491 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1267 : ¬(PrespectralSpace (sp26)) :=
  propLogic38 _ _ fact492 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1268 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic27 _ _ fact493 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1269 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic38 _ _ fact494 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1270 : LocallyPathConnectedSpace (sp26) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp51)))
private theorem fact1271 : LocallyConnectedSpace (sp26) :=
  propLogic3 _ _ fact1270 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp26)))
private theorem fact1272 : CountablyCompactSpace (sp51) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp65)))
private theorem fact1273 : CountablyCompactSpace (sp26) :=
  propLogic27 _ _ fact1272 («conditional_rule.closed-extension-countably-compact» (X := (sp51)))
private theorem fact1274 : ¬(FirstCountableTopology (sp26)) :=
  propLogic38 _ _ fact498 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1275 : ¬(PerfectlyNormalSpace (sp26)) :=
  propLogic24 _ _ _ fact1273 fact1274 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp26)))
private theorem fact1276 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic24 _ _ _ fact1271 fact1275 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp26)))
private theorem fact1277 : ¬(Finite (sp26)) :=
  propLogic38 _ _ fact496 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1278 : Countable (sp26) :=
  propLogic27 _ _ fact497 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1279 : ¬(SecondCountableTopology (sp26)) :=
  propLogic38 _ _ fact499 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1280 : BaireSpace (sp26) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1281 : T0Space (sp26) :=
  propLogic27 _ _ fact501 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1282 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic79 _ _ fact1054 («conditional_rule.open-extension-t-d» (X := (sp25)))
private theorem fact1283 : ¬(T1Space (sp7)) :=
  have h2775 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2775
  have _h2774 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have h2779 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2779
  have _h2778 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1285 : ¬(T2Space (sp7)) :=
  have h2783 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2783
  have _h2782 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1286 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic79 _ _ fact1059 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1287 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic79 _ _ fact1061 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1288 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic79 _ _ fact1063 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic79 _ _ fact1065 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1290 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic69 _ _ fact1067 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic79 _ _ fact1069 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic79 _ _ fact1071 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1293 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic79 _ _ fact1073 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1294 : CompactSpace (sp7) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1295 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic79 _ _ fact1077 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1296 : ¬(PrespectralSpace (sp7)) :=
  propLogic79 _ _ fact1079 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1297 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic69 _ _ fact1245 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic79 _ _ fact1246 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h2813 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2813
  have _h2812 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1300 : ¬(Finite (sp7)) :=
  propLogic79 _ _ fact1248 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1301 : Countable (sp7) :=
  propLogic69 _ _ fact1086 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1302 : ¬(FirstCountableTopology (sp7)) :=
  propLogic79 _ _ fact1088 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1303 : ¬(SecondCountableTopology (sp7)) :=
  propLogic79 _ _ fact1090 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1304 : BaireSpace (sp7) :=
  propLogic69 _ _ fact1092 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1305 : T0Space (sp7) :=
  propLogic69 _ _ fact1094 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1306 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic38 _ _ fact526 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1307 : ¬(T1Space (sp39)) :=
  propLogic1 _ _ fact1306 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp39)))
private theorem fact1308 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic38 _ _ fact531 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1309 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic0 _ _ fact1308 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp39)))
private theorem fact1310 : TopologyByExample.PathPreconnectedSpace (sp39) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp61)))
private theorem fact1311 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp61)) :=
  have _h2840 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1312 : ¬(TopologyByExample.ArcConnectedSpace (sp39)) :=
  propLogic31 _ _ fact1311 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp61)))
private theorem fact1313 : ¬(T2Space (sp39)) :=
  propLogic21 _ _ _ fact1310 fact1312 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp39)))
private theorem fact1314 : TopologyByExample.DSpace (sp39) :=
  propLogic27 _ _ fact530 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1315 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic38 _ _ fact532 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1316 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic31 _ _ fact533 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1317 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic73 _ _ _ fact534 fact530 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1318 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic38 _ _ fact535 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1319 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic38 _ _ fact536 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1320 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic38 _ _ fact537 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1321 : CompactSpace (sp39) :=
  propLogic27 _ _ fact538 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1322 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic38 _ _ fact539 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1323 : ¬(PrespectralSpace (sp39)) :=
  propLogic38 _ _ fact540 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1324 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic27 _ _ fact541 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1325 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic38 _ _ fact542 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1326 : LocallyPathConnectedSpace (sp39) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp61)))
private theorem fact1327 : LocallyConnectedSpace (sp39) :=
  propLogic3 _ _ fact1326 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp39)))
private theorem fact1328 : CountablyCompactSpace (sp61) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1329 : CountablyCompactSpace (sp39) :=
  propLogic27 _ _ fact1328 («conditional_rule.closed-extension-countably-compact» (X := (sp61)))
private theorem fact1330 : ¬(FirstCountableTopology (sp39)) :=
  propLogic38 _ _ fact546 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1331 : ¬(PerfectlyNormalSpace (sp39)) :=
  propLogic24 _ _ _ fact1329 fact1330 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp39)))
private theorem fact1332 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic24 _ _ _ fact1327 fact1331 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp39)))
private theorem fact1333 : ¬(Finite (sp39)) :=
  propLogic38 _ _ fact544 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1334 : Countable (sp39) :=
  propLogic27 _ _ fact545 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1335 : ¬(SecondCountableTopology (sp39)) :=
  propLogic38 _ _ fact547 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1336 : BaireSpace (sp39) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1337 : T0Space (sp39) :=
  propLogic27 _ _ fact549 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1338 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic79 _ _ fact550 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1339 : ¬(T1Space (sp20)) :=
  have h2896 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h2896
  have _h2895 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1340 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have h2900 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h2900
  have _h2899 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1341 : ¬(T2Space (sp20)) :=
  have h2904 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h2904
  have _h2903 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1342 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic79 _ _ fact554 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1343 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic79 _ _ fact555 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1344 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic79 _ _ fact556 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1345 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic93 _ _ fact557 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1346 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic94 _ _ _ fact558 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1347 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic79 _ _ fact559 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1348 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic79 _ _ fact560 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1349 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic69 _ _ fact561 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1350 : ¬(CompactSpace (sp20)) :=
  propLogic79 _ _ fact562 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1351 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic79 _ _ fact563 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1352 : ¬(PrespectralSpace (sp20)) :=
  propLogic79 _ _ fact564 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1353 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic79 _ _ fact565 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1354 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic79 _ _ fact566 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1355 : ¬(ZeroDimensionalSpace (sp20)) :=
  have h2934 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h2934
  have _h2933 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1356 : ¬(Finite (sp20)) :=
  propLogic79 _ _ fact568 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1357 : ¬(Countable (sp20)) :=
  propLogic79 _ _ fact569 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1358 : FirstCountableTopology (sp20) :=
  propLogic69 _ _ fact572 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1359 : ¬(SecondCountableTopology (sp20)) :=
  propLogic79 _ _ fact573 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1360 : BaireSpace (sp20) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1361 : T0Space (sp20) :=
  propLogic69 _ _ fact575 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1362 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic38 _ _ fact576 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1363 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic38 _ _ fact580 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1364 : ¬(T1Space (sp5)) :=
  propLogic1 _ _ fact1363 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp5)))
private theorem fact1365 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic38 _ _ fact591 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic1 _ _ fact1365 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1367 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp23)))
private theorem fact1368 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp23)) :=
  have h2964 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h2964
  have _h2963 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact1369 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic31 _ _ fact1368 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp23)))
private theorem fact1370 : ¬(T2Space (sp5)) :=
  propLogic21 _ _ _ fact1367 fact1369 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1371 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic38 _ _ fact581 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1372 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic38 _ _ fact582 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1373 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic31 _ _ fact583 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1374 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic95 _ _ _ fact584 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1375 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic38 _ _ fact585 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1376 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic38 _ _ fact586 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1377 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic27 _ _ fact587 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1378 : CompactSpace (sp5) :=
  propLogic27 _ _ fact588 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1379 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic38 _ _ fact589 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1380 : ¬(PrespectralSpace (sp5)) :=
  propLogic38 _ _ fact590 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1381 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic38 _ _ fact592 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1382 : PreconnectedSpace (sp5) :=
  propLogic3 _ _ fact1367 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact1383 : ¬(SecondCountableTopology (sp5)) :=
  propLogic38 _ _ fact597 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1384 : ¬(IndiscreteTopology (sp5)) :=
  propLogic0 _ _ fact1383 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp5)))
private theorem fact1385 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic24 _ _ _ fact1382 fact1384 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact1386 : ¬(Finite (sp5)) :=
  propLogic38 _ _ fact594 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1387 : ¬(Countable (sp5)) :=
  propLogic38 _ _ fact595 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1388 : FirstCountableTopology (sp5) :=
  propLogic27 _ _ fact596 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1389 : BaireSpace (sp5) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1390 : T0Space (sp5) :=
  propLogic27 _ _ fact599 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1391 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic79 _ _ fact600 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact1392 : ¬(T1Space (sp2)) :=
  have h3013 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3013
  have h3014 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3014
  have h3012 : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := h3012
  have _h3011 : Nonempty (sp15) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1393 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have h3019 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3019
  have h3020 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3020
  have h3018 : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := h3018
  have _h3017 : Nonempty (sp15) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1394 : ¬(T2Space (sp2)) :=
  have h3025 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3025
  have h3026 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3026
  have h3024 : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := h3024
  have _h3023 : Nonempty (sp15) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1395 : TopologyByExample.DSpace (sp2) :=
  propLogic69 _ _ fact604 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1396 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic79 _ _ fact605 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1397 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic79 _ _ fact606 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1398 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic93 _ _ fact607 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1399 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic94 _ _ _ fact608 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic79 _ _ fact609 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1401 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic79 _ _ fact610 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1402 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic69 _ _ fact611 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1403 : CompactSpace (sp2) :=
  propLogic69 _ _ fact612 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1404 : LocallyCompactSpace (sp2) :=
  propLogic69 _ _ fact613 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1405 : ¬(PrespectralSpace (sp2)) :=
  propLogic79 _ _ fact614 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1406 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic79 _ _ fact615 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1407 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic79 _ _ fact616 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h3057 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3057
  have h3058 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3058
  have h3056 : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := h3056
  have _h3055 : Nonempty (sp15) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1409 : ¬(Finite (sp2)) :=
  propLogic79 _ _ fact618 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1410 : ¬(Countable (sp2)) :=
  propLogic79 _ _ fact619 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1411 : FirstCountableTopology (sp2) :=
  propLogic69 _ _ fact620 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1412 : ¬(SecondCountableTopology (sp2)) :=
  propLogic79 _ _ fact621 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1413 : BaireSpace (sp2) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1414 : T0Space (sp2) :=
  propLogic69 _ _ fact623 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1415 : TopologyByExample.TDSpace (sp49) :=
  propLogic11 _ _ _ Shared02.fact131 Shared03.fact694 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1416 : ¬(T1Space (sp49)) :=
  have _h3075 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3076 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact697 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1417 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3079 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3080 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ _ Shared00.fact159 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1418 : ¬(T2Space (sp49)) :=
  have _h3083 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3084 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ Shared00.fact166 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1419 : TopologyByExample.DSpace (sp49) :=
  propLogic11 _ _ _ Shared02.fact150 Shared03.fact675 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1420 : TopologyByExample.SoberSpace (sp49) :=
  propLogic11 _ _ _ Shared02.fact154 Shared03.fact676 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1421 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic4 _ _ fact1420 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h3093 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3094 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact130 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1423 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h3097 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3098 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared02.fact156 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1424 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h3101 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3102 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact133 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1425 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h3105 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3106 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact132 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1426 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic11 _ _ _ Shared02.fact149 Shared03.fact685 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1427 : CompactSpace (sp49) :=
  propLogic11 _ _ _ Shared02.fact134 Shared03.fact681 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1428 : LocallyCompactSpace (sp49) :=
  propLogic11 _ _ _ Shared02.fact148 Shared03.fact672 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1429 : ¬(PrespectralSpace (sp49)) :=
  have _h3115 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact147 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1430 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h3119 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3120 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ _ _ Shared03.fact679 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1431 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h3123 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3124 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact155 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1432 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3127 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3128 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact146 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1433 : ¬(Finite (sp49)) :=
  have _h3131 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3132 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact152 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1434 : ¬(Countable (sp49)) :=
  have _h3135 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3136 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact128 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1435 : FirstCountableTopology (sp49) :=
  propLogic11 _ _ _ Shared02.fact153 Shared02.fact437 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1436 : ¬(SecondCountableTopology (sp49)) :=
  have _h3141 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic31 _ _ Shared02.fact151 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1437 : BaireSpace (sp49) :=
  have _h3144 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3145 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic42 _ _ _ _ _ _ _ Shared02.fact138 Shared03.fact672 Shared03.fact677 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1438 : T0Space (sp49) :=
  propLogic11 _ _ _ Shared02.fact157 Shared03.fact693 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1439 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic79 _ _ fact653 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1440 : ¬(T1Space (sp41)) :=
  have h3153 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3153
  have _h3152 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1441 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have h3157 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3157
  have _h3156 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1442 : ¬(T2Space (sp41)) :=
  have h3161 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3161
  have _h3160 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1443 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic79 _ _ fact657 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1444 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic79 _ _ fact658 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1445 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic79 _ _ fact659 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1446 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic93 _ _ fact660 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1447 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic94 _ _ _ fact661 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1448 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic79 _ _ fact662 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1449 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic79 _ _ fact663 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1450 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic69 _ _ fact664 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1451 : ¬(CompactSpace (sp41)) :=
  propLogic79 _ _ fact665 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1452 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic79 _ _ fact666 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1453 : ¬(PrespectralSpace (sp41)) :=
  propLogic79 _ _ fact667 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1454 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic69 _ _ fact668 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1455 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic79 _ _ fact669 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1456 : ¬(ZeroDimensionalSpace (sp41)) :=
  have h3191 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3191
  have _h3190 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1457 : ¬(Finite (sp41)) :=
  propLogic79 _ _ fact671 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1458 : ¬(Countable (sp41)) :=
  propLogic79 _ _ fact672 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1459 : FirstCountableTopology (sp41) :=
  propLogic69 _ _ fact673 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1460 : ¬(SecondCountableTopology (sp41)) :=
  propLogic79 _ _ fact674 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1461 : BaireSpace (sp41) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1462 : T0Space (sp41) :=
  propLogic69 _ _ fact676 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1463 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic38 _ _ fact677 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1464 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic38 _ _ fact681 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1465 : ¬(T1Space (sp21)) :=
  propLogic1 _ _ fact1464 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp21)))
private theorem fact1466 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic38 _ _ fact682 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1467 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic0 _ _ fact1466 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1468 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact1469 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have h3221 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3221
  have _h3220 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1470 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic31 _ _ fact1469 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact1471 : ¬(T2Space (sp21)) :=
  propLogic21 _ _ _ fact1468 fact1470 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1472 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic38 _ _ fact683 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1473 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic31 _ _ fact684 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1474 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic95 _ _ _ fact685 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1475 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic38 _ _ fact686 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1476 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic38 _ _ fact687 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1477 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic27 _ _ fact688 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1478 : CompactSpace (sp21) :=
  propLogic27 _ _ fact689 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1479 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic38 _ _ fact690 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1480 : ¬(PrespectralSpace (sp21)) :=
  propLogic38 _ _ fact691 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1481 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic27 _ _ fact692 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1482 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic38 _ _ fact693 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1483 : PreconnectedSpace (sp21) :=
  propLogic3 _ _ fact1468 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp21)))
private theorem fact1484 : ¬(SecondCountableTopology (sp21)) :=
  propLogic38 _ _ fact698 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1485 : ¬(IndiscreteTopology (sp21)) :=
  propLogic0 _ _ fact1484 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp21)))
private theorem fact1486 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic24 _ _ _ fact1483 fact1485 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp21)))
private theorem fact1487 : ¬(Finite (sp21)) :=
  propLogic38 _ _ fact695 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1488 : ¬(Countable (sp21)) :=
  propLogic38 _ _ fact696 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1489 : FirstCountableTopology (sp21) :=
  propLogic27 _ _ fact697 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1490 : BaireSpace (sp21) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1491 : T0Space (sp21) :=
  propLogic27 _ _ fact700 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1492 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic79 _ _ fact701 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1493 : ¬(T1Space (sp24)) :=
  have h3269 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3269
  have _h3268 : Nonempty (sp47) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1494 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have h3273 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3273
  have _h3272 : Nonempty (sp47) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1495 : ¬(T2Space (sp24)) :=
  have h3277 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3277
  have _h3276 : Nonempty (sp47) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1496 : TopologyByExample.DSpace (sp24) :=
  propLogic69 _ _ fact705 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1497 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic79 _ _ fact706 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1498 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic79 _ _ fact707 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1499 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic93 _ _ fact708 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1500 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic94 _ _ _ fact709 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1501 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic79 _ _ fact710 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1502 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic79 _ _ fact711 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1503 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic69 _ _ fact712 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1504 : CompactSpace (sp24) :=
  propLogic69 _ _ fact713 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1505 : LocallyCompactSpace (sp24) :=
  propLogic69 _ _ fact714 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1506 : ¬(PrespectralSpace (sp24)) :=
  propLogic79 _ _ fact715 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1507 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic69 _ _ fact716 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1508 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic79 _ _ fact717 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1509 : ¬(ZeroDimensionalSpace (sp24)) :=
  have h3307 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3307
  have _h3306 : Nonempty (sp47) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1510 : ¬(Finite (sp24)) :=
  propLogic79 _ _ fact719 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1511 : ¬(Countable (sp24)) :=
  propLogic79 _ _ fact720 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1512 : FirstCountableTopology (sp24) :=
  propLogic69 _ _ fact721 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1513 : ¬(SecondCountableTopology (sp24)) :=
  propLogic79 _ _ fact722 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1514 : BaireSpace (sp24) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1515 : T0Space (sp24) :=
  propLogic69 _ _ fact724 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1516 : TopologyByExample.TDSpace (sp48) :=
  propLogic69 _ _ fact725 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1517 : ¬(T1Space (sp48)) :=
  have h3325 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3325
  have _h3324 : Nonempty (sp64) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1518 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have h3329 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3329
  have _h3328 : Nonempty (sp64) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1519 : ¬(T2Space (sp48)) :=
  have h3333 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3333
  have _h3332 : Nonempty (sp64) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1520 : TopologyByExample.DSpace (sp48) :=
  propLogic69 _ _ fact729 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1521 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic79 _ _ fact730 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1522 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic79 _ _ fact731 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1523 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic93 _ _ fact732 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1524 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic94 _ _ _ fact733 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1525 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic79 _ _ fact734 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1526 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic79 _ _ fact735 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1527 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic69 _ _ fact736 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1528 : CompactSpace (sp48) :=
  propLogic69 _ _ fact737 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1529 : LocallyCompactSpace (sp48) :=
  propLogic69 _ _ fact738 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1530 : ¬(PrespectralSpace (sp48)) :=
  propLogic79 _ _ fact739 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1531 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic69 _ _ fact740 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1532 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic79 _ _ fact741 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1533 : ¬(ZeroDimensionalSpace (sp48)) :=
  have h3363 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3363
  have _h3362 : Nonempty (sp64) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1534 : ¬(Finite (sp48)) :=
  propLogic79 _ _ fact743 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1535 : ¬(Countable (sp48)) :=
  propLogic79 _ _ fact744 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1536 : FirstCountableTopology (sp48) :=
  propLogic69 _ _ fact745 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1537 : ¬(SecondCountableTopology (sp48)) :=
  propLogic79 _ _ fact746 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1538 : BaireSpace (sp48) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1539 : T0Space (sp48) :=
  propLogic69 _ _ fact748 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1540 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact384 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1541 : ¬(T1Space (sp58)) :=
  propLogic41 _ _ _ Shared03.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1542 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact752 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1543 : ¬(T2Space (sp58)) :=
  propLogic41 _ _ _ Shared03.fact766 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1544 : TopologyByExample.DSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact150 Shared03.fact356 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1545 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact158 Shared03.fact394 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1546 : TopologyByExample.SoberSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact154 Shared03.fact393 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1547 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic44 _ _ _ Shared02.fact130 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1548 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact156 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1549 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact133 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1550 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact132 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1551 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact149 Shared03.fact472 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1552 : CompactSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact134 Shared03.fact468 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1553 : LocallyCompactSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact148 Shared03.fact463 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1554 : ¬(PrespectralSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact147 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1555 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact140 Shared03.fact338 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1556 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact155 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1557 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1558 : ¬(Finite (sp58)) :=
  propLogic44 _ _ _ Shared02.fact152 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1559 : ¬(Countable (sp58)) :=
  propLogic44 _ _ _ Shared02.fact128 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1560 : FirstCountableTopology (sp58) :=
  propLogic64 _ _ _ Shared02.fact153 Shared03.fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1561 : ¬(SecondCountableTopology (sp58)) :=
  propLogic44 _ _ _ Shared02.fact151 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1562 : BaireSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact138 Shared00.fact131 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1563 : T0Space (sp58) :=
  propLogic64 _ _ _ Shared02.fact157 Shared03.fact387 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1564 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic79 _ _ fact57 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact1565 : ¬(T1Space (sp37)) :=
  have h3429 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3429
  have h3430 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h3430
  have _h3428 : Nonempty (sp59) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1566 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have h3434 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3434
  have h3435 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h3435
  have _h3433 : Nonempty (sp59) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1567 : ¬(T2Space (sp37)) :=
  have h3439 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3439
  have h3440 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h3440
  have _h3438 : Nonempty (sp59) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1568 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic79 _ _ fact71 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1569 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic79 _ _ fact73 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1570 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic79 _ _ fact78 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1571 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic93 _ _ fact83 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1572 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic94 _ _ _ fact86 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1573 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic79 _ _ fact90 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1574 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic79 _ _ fact92 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1575 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic69 _ _ fact94 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1576 : ¬(CompactSpace (sp37)) :=
  propLogic79 _ _ fact97 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1577 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic79 _ _ fact99 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1578 : ¬(PrespectralSpace (sp37)) :=
  propLogic79 _ _ fact102 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1579 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic79 _ _ fact104 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1580 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic79 _ _ fact107 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1581 : ¬(ZeroDimensionalSpace (sp37)) :=
  have h3470 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3470
  have h3471 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h3471
  have _h3469 : Nonempty (sp59) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1582 : ¬(Finite (sp37)) :=
  propLogic79 _ _ fact114 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1583 : ¬(Countable (sp37)) :=
  propLogic79 _ _ fact116 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1584 : FirstCountableTopology (sp37) :=
  propLogic69 _ _ fact571 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1585 : SecondCountableTopology (sp37) :=
  propLogic69 _ _ fact749 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1586 : BaireSpace (sp37) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1587 : T0Space (sp37) :=
  propLogic69 _ _ fact123 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1588 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic38 _ _ fact750 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1589 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic38 _ _ fact754 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1590 : ¬(T1Space (sp16)) :=
  propLogic1 _ _ fact1589 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact1591 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic38 _ _ fact765 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1592 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic1 _ _ fact1591 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact1593 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp42)))
private theorem fact1594 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp42)) :=
  have h3501 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3501
  have h3502 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h3502
  have _h3500 : Nonempty (sp59) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp59)))
private theorem fact1595 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic31 _ _ fact1594 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp42)))
private theorem fact1596 : ¬(T2Space (sp16)) :=
  propLogic21 _ _ _ fact1593 fact1595 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact1597 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic38 _ _ fact755 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1598 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic38 _ _ fact756 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1599 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic31 _ _ fact757 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1600 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic95 _ _ _ fact758 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1601 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic38 _ _ fact759 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1602 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic38 _ _ fact760 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1603 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic27 _ _ fact761 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1604 : CompactSpace (sp16) :=
  propLogic27 _ _ fact762 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1605 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic38 _ _ fact763 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1606 : ¬(PrespectralSpace (sp16)) :=
  propLogic38 _ _ fact764 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1607 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic38 _ _ fact766 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1608 : LocallyPathConnectedSpace (sp16) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp42)))
private theorem fact1609 : LocallyConnectedSpace (sp16) :=
  propLogic3 _ _ fact1608 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp16)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic17 _ _ _ fact1609 fact1599 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp16)))
private theorem fact1611 : ¬(Finite (sp16)) :=
  propLogic38 _ _ fact768 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1612 : ¬(Countable (sp16)) :=
  propLogic38 _ _ fact769 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1613 : FirstCountableTopology (sp16) :=
  propLogic27 _ _ fact770 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1614 : SecondCountableTopology (sp16) :=
  propLogic27 _ _ fact771 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1615 : BaireSpace (sp16) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1616 : T0Space (sp16) :=
  propLogic27 _ _ fact773 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1617 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic38 _ _ fact56 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1618 : ¬(T1Space (sp56)) :=
  have _h3549 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h3552 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1620 : ¬(T2Space (sp56)) :=
  have _h3555 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1621 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic38 _ _ fact59 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1622 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic38 _ _ fact64 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1623 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic38 _ _ fact77 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic31 _ _ fact82 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1625 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic95 _ _ _ fact85 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic38 _ _ fact89 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic38 _ _ fact88 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic27 _ _ fact75 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1629 : ¬(CompactSpace (sp56)) :=
  propLogic38 _ _ fact96 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1630 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic38 _ _ fact76 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1631 : ¬(PrespectralSpace (sp56)) :=
  propLogic38 _ _ fact101 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1632 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic27 _ _ fact260 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic38 _ _ fact106 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h3584 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1635 : ¬(Finite (sp56)) :=
  propLogic38 _ _ fact113 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1636 : ¬(Countable (sp56)) :=
  propLogic38 _ _ fact81 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1637 : FirstCountableTopology (sp56) :=
  propLogic27 _ _ fact570 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1638 : SecondCountableTopology (sp56) :=
  propLogic27 _ _ fact80 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1639 : BaireSpace (sp56) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1640 : T0Space (sp56) :=
  propLogic27 _ _ fact63 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1641 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic38 _ _ fact774 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1642 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic38 _ _ fact778 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1643 : ¬(T1Space (sp38)) :=
  propLogic1 _ _ fact1642 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp38)))
private theorem fact1644 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic38 _ _ fact779 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1645 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic0 _ _ fact1644 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp38)))
private theorem fact1646 : TopologyByExample.PathPreconnectedSpace (sp38) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact1647 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  have _h3613 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1648 : ¬(TopologyByExample.ArcConnectedSpace (sp38)) :=
  propLogic31 _ _ fact1647 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact1649 : ¬(T2Space (sp38)) :=
  propLogic21 _ _ _ fact1646 fact1648 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp38)))
private theorem fact1650 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic38 _ _ fact780 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1651 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic31 _ _ fact781 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1652 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic95 _ _ _ fact782 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1653 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic38 _ _ fact783 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1654 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic38 _ _ fact784 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1655 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic27 _ _ fact785 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1656 : CompactSpace (sp38) :=
  propLogic27 _ _ fact786 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1657 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic38 _ _ fact787 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1658 : ¬(PrespectralSpace (sp38)) :=
  propLogic38 _ _ fact788 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1659 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic27 _ _ fact789 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1660 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic38 _ _ fact790 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1661 : LocallyPathConnectedSpace (sp38) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp60)))
private theorem fact1662 : LocallyConnectedSpace (sp38) :=
  propLogic3 _ _ fact1661 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp38)))
private theorem fact1663 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic17 _ _ _ fact1662 fact1651 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp38)))
private theorem fact1664 : ¬(Finite (sp38)) :=
  propLogic38 _ _ fact792 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1665 : ¬(Countable (sp38)) :=
  propLogic38 _ _ fact793 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1666 : FirstCountableTopology (sp38) :=
  propLogic27 _ _ fact794 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1667 : SecondCountableTopology (sp38) :=
  propLogic27 _ _ fact795 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1668 : BaireSpace (sp38) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1669 : T0Space (sp38) :=
  propLogic27 _ _ fact797 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1670 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1227 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1671 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1670 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1672 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic16 _ _ _ fact1202 fact1671 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1673 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic10 _ _ _ fact1203 fact1672 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1674 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic17 _ _ _ fact1201 fact1227 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1675 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1674 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1676 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1675 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1677 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1676 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1678 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic9 _ _ _ fact1213 fact1675 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1679 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1680 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1679 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1681 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1680 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1682 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1675 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1683 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1681 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1684 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1681 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1685 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1232 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
-- 00000000100000000000000: sum(real-scott, sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact9, fact10, fact12, fact14, fact15, fact17, fact18, fact20, fact21, fact22, fact23, fact24, fact26, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (256 : Nat).testBit i.val) :=
  Core.mk_realises 256 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact9) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact15) (dec_false fact17) (dec_false fact18) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact31, realises11⟩
-- 00001000100000000000000: sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (272 : Nat).testBit i.val) :=
  Core.mk_realises 272 (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact55, realises12⟩
-- 00000000000100000000000: sum(spec-reals, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact58, fact62, fact67, fact70, fact72, fact74, fact79, fact84, fact87, fact91, fact93, fact95, fact98, fact100, fact103, fact105, fact108, fact112, fact115, fact117, fact118, fact119, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (2048 : Nat).testBit i.val) :=
  Core.mk_realises 2048 (dec_false fact58) (dec_false fact62) (dec_false fact67) (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_false fact79) (dec_false fact84) (dec_false fact87) (dec_false fact91) (dec_false fact93) (dec_true fact95) (dec_false fact98) (dec_false fact100) (dec_false fact103) (dec_false fact105) (dec_false fact108) (dec_false fact112) (dec_false fact115) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact124, realises13⟩
-- 00000000100010000000000: open-extension(sum(real-scott, sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) := ⟨fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4352 : Nat).testBit i.val) :=
  Core.mk_realises 4352 (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact148, realises24⟩
-- 00001000100010000000000: open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4368 : Nat).testBit i.val) :=
  Core.mk_realises 4368 (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact172, realises25⟩
-- 00000000000110000000000: open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (6144 : Nat).testBit i.val) :=
  Core.mk_realises 6144 (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact196, realises26⟩
-- 00000000100000010000000: sum(real-scott, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33024 : Nat).testBit i.val) :=
  Core.mk_realises 33024 (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact220, realises73⟩
-- 00001000100000010000000: sum(either-or, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33040 : Nat).testBit i.val) :=
  Core.mk_realises 33040 (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact244, realises74⟩
-- 00000000000100010000000: sum(spec-reals, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (34816 : Nat).testBit i.val) :=
  Core.mk_realises 34816 (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (34816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact269, realises75⟩
-- 00000000100010010000000: open-extension(sum(real-scott, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37120 : Nat).testBit i.val) :=
  Core.mk_realises 37120 (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact293, realises87⟩
-- 00001000100010010000000: open-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37136 : Nat).testBit i.val) :=
  Core.mk_realises 37136 (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact317, realises88⟩
-- 00000000000110010000000: open-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (38912 : Nat).testBit i.val) :=
  Core.mk_realises 38912 (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (38912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact341, realises89⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact365, realises142⟩
-- 00001000100000000001000: sum(johnstone-dcpo, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact8, fact374, fact11, fact13, fact375, fact16, fact376, fact19, fact377, fact378, fact379, fact380, fact25, fact27, fact381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524560 : Nat).testBit i.val) :=
  Core.mk_realises 524560 (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact8) (dec_false fact374) (dec_false fact11) (dec_false fact13) (dec_false fact375) (dec_false fact16) (dec_false fact376) (dec_false fact19) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_false fact25) (dec_false fact27) (dec_false fact381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact30, realises143⟩
-- 00000000100010000001000: open-extension(sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528640 : Nat).testBit i.val) :=
  Core.mk_realises 528640 (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact405, realises154⟩
-- 00001000100010000001000: open-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (528656 : Nat).testBit i.val) :=
  Core.mk_realises 528656 (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact429, realises155⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact453, realises168⟩
-- 00000000100000010001000: sum(johnstone-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (557312 : Nat).testBit i.val) :=
  Core.mk_realises 557312 (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact477, realises180⟩
-- 00001000100000010001000: johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared02.fact728, Shared01.fact245, Shared01.fact244, Shared01.fact246, Shared02.fact709, Shared02.fact725, Shared02.fact726, Shared02.fact687, Shared01.fact96, Shared02.fact692, Shared02.fact691, Shared02.fact697, Shared02.fact715, Shared02.fact698, Shared02.fact699, Shared01.fact80, Shared02.fact716, Shared01.fact248, Shared02.fact711, Shared02.fact689, Shared02.fact686, Shared02.fact690, Shared01.fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared02.fact728) (dec_false Shared01.fact245) (dec_false Shared01.fact244) (dec_false Shared01.fact246) (dec_true Shared02.fact709) (dec_false Shared02.fact725) (dec_false Shared02.fact726) (dec_false Shared02.fact687) (dec_true Shared01.fact96) (dec_false Shared02.fact692) (dec_false Shared02.fact691) (dec_false Shared02.fact697) (dec_false Shared02.fact715) (dec_false Shared02.fact698) (dec_false Shared02.fact699) (dec_true Shared01.fact80) (dec_false Shared02.fact716) (dec_false Shared01.fact248) (dec_false Shared02.fact711) (dec_true Shared02.fact689) (dec_false Shared02.fact686) (dec_false Shared02.fact690) (dec_false Shared01.fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared02.fact731, realises181⟩
-- 00001000000010010001000: open-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (561168 : Nat).testBit i.val) :=
  Core.mk_realises 561168 (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_true fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact501, realises184⟩
-- 00000000100010010001000: open-extension(sum(johnstone-dcpo, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (561408 : Nat).testBit i.val) :=
  Core.mk_realises 561408 (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_true fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_true fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact525, realises193⟩
-- 00001000100010010001000: open-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (561424 : Nat).testBit i.val) :=
  Core.mk_realises 561424 (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_true fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_true fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact549, realises194⟩
-- 00000000000100000000100: sum(long-ray, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact572, fact573, fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_true fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact572) (dec_false fact573) (dec_false fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact575, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact587) (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact599, realises226⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_true fact612) (dec_true fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_true fact620) (dec_false fact621) (dec_false fact622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact623, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_true fact635) (dec_true fact636) (dec_true fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact647, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared02.fact838, fact648, fact649, fact650, Shared02.fact830, Shared02.fact840, Shared02.fact837, Shared02.fact822, Shared02.fact835, Shared02.fact823, Shared02.fact824, Shared02.fact828, Shared02.fact826, Shared02.fact833, Shared02.fact827, Shared02.fact825, Shared02.fact834, fact651, Shared02.fact831, Shared02.fact829, Shared02.fact832, Shared02.fact836, fact652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true Shared02.fact838) (dec_true fact648) (dec_false fact649) (dec_false fact650) (dec_true Shared02.fact830) (dec_false Shared02.fact840) (dec_false Shared02.fact837) (dec_false Shared02.fact822) (dec_false Shared02.fact835) (dec_false Shared02.fact823) (dec_false Shared02.fact824) (dec_true Shared02.fact828) (dec_true Shared02.fact826) (dec_true Shared02.fact833) (dec_false Shared02.fact827) (dec_false Shared02.fact825) (dec_false Shared02.fact834) (dec_false fact651) (dec_false Shared02.fact831) (dec_false Shared02.fact829) (dec_true Shared02.fact832) (dec_false Shared02.fact836) (dec_false fact652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared02.fact839, realises239⟩
-- 00000000000100010000100: sum(long-ray, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness271 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises271 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  Core.mk_realises 1083392 (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact673) (dec_false fact674) (dec_false fact675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact676, realises271⟩
-- 00000000000110010000100: open-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness278 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises278 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  Core.mk_realises 1087488 (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_true fact697) (dec_false fact698) (dec_false fact699)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact700, realises278⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_true fact712) (dec_true fact713) (dec_true fact714) (dec_false fact715) (dec_true fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_false fact722) (dec_false fact723)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact724, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact725) (dec_true fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_false fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_true fact745) (dec_false fact746) (dec_false fact747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact748, realises291⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact57, fact61, fact66, fact69, fact71, fact73, fact78, fact83, fact86, fact90, fact92, fact94, fact97, fact99, fact102, fact104, fact107, fact111, fact114, fact116, fact571, fact749, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact57) (dec_false fact61) (dec_false fact66) (dec_false fact69) (dec_false fact71) (dec_false fact73) (dec_false fact78) (dec_false fact83) (dec_false fact86) (dec_false fact90) (dec_false fact92) (dec_true fact94) (dec_false fact97) (dec_false fact99) (dec_false fact102) (dec_false fact104) (dec_false fact107) (dec_false fact111) (dec_false fact114) (dec_false fact116) (dec_true fact571) (dec_true fact749) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact123, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_true fact770) (dec_true fact771) (dec_false fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact773, realises338⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨fact56, fact60, fact65, fact68, fact59, fact64, fact77, fact82, fact85, fact89, fact88, fact75, fact96, fact76, fact101, fact260, fact106, fact110, fact113, fact81, fact570, fact80, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false fact56) (dec_false fact60) (dec_false fact65) (dec_false fact68) (dec_false fact59) (dec_false fact64) (dec_false fact77) (dec_false fact82) (dec_false fact85) (dec_false fact89) (dec_false fact88) (dec_true fact75) (dec_false fact96) (dec_false fact76) (dec_false fact101) (dec_true fact260) (dec_false fact106) (dec_false fact110) (dec_false fact113) (dec_false fact81) (dec_true fact570) (dec_true fact80) (dec_false fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, fact63, realises379⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_true fact786) (dec_false fact787) (dec_false fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_true fact795) (dec_false fact796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact797, realises386⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_true fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact821, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_true fact844)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact845, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact846, fact847, fact849, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact848, fact865, fact872, fact873, fact874, fact870, fact875, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact846) (dec_false fact847) (dec_false fact849) (dec_false fact853) (dec_true fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_true fact862) (dec_false fact863) (dec_false fact864) (dec_false fact848) (dec_false fact865) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact870) (dec_false fact875) (dec_true fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact877, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact878, fact879, fact881, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact880, fact897, fact904, fact905, fact906, fact902, fact907, fact908⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact878) (dec_false fact879) (dec_false fact881) (dec_false fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact880) (dec_false fact897) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact902) (dec_false fact907) (dec_true fact908)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact909, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact910, fact912, fact914, fact918, fact911, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact913, fact929, fact936, fact937, fact938, fact934, fact939, fact940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact910) (dec_false fact912) (dec_false fact914) (dec_false fact918) (dec_false fact911) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_false fact913) (dec_false fact929) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact934) (dec_false fact939) (dec_true fact940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact941, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact965, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact989, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact990, fact991, fact993, fact997, fact998, fact992, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1016, fact1017, fact1018, fact1014, fact1019, fact1020⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact990) (dec_false fact991) (dec_false fact993) (dec_false fact997) (dec_true fact998) (dec_false fact992) (dec_false fact999) (dec_false fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1014) (dec_false fact1019) (dec_true fact1020)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1021, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1022, fact1024, fact1026, fact1030, fact1023, fact1025, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1048, fact1049, fact1050, fact1046, fact1051, fact1052⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1022) (dec_false fact1024) (dec_false fact1026) (dec_false fact1030) (dec_false fact1023) (dec_false fact1025) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_false fact1041) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1046) (dec_false fact1051) (dec_true fact1052)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1053, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1055, fact1056, fact1057, fact1058, fact1060, fact1062, fact1064, fact1066, fact1068, fact1070, fact1072, fact1074, fact1076, fact1078, fact1080, fact1081, fact1082, fact1083, fact1084, fact1087, fact1089, fact1091, fact1093⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1060) (dec_false fact1062) (dec_false fact1064) (dec_false fact1066) (dec_true fact1068) (dec_false fact1070) (dec_false fact1072) (dec_false fact1074) (dec_false fact1076) (dec_false fact1078) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1087) (dec_false fact1089) (dec_false fact1091) (dec_true fact1093)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1095, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1119, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1143, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1144, fact1145, fact1147, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1146, fact1163, fact1170, fact1171, fact1172, fact1168, fact1173, fact1174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1144) (dec_false fact1145) (dec_false fact1147) (dec_false fact1151) (dec_true fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1146) (dec_false fact1163) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1168) (dec_false fact1173) (dec_true fact1174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1175, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1199, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1204, fact1205, fact1207, fact1208, fact1210, fact1212, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1224, fact1225, fact1230, fact1231, fact1235, fact1236, fact1237, fact1239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1204) (dec_true fact1205) (dec_true fact1207) (dec_true fact1208) (dec_true fact1210) (dec_true fact1212) (dec_true fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1224) (dec_false fact1225) (dec_false fact1230) (dec_false fact1231) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1241, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1054, fact1242, fact1243, fact1244, fact1059, fact1061, fact1063, fact1065, fact1067, fact1069, fact1071, fact1073, fact1075, fact1077, fact1079, fact1245, fact1246, fact1247, fact1248, fact1086, fact1088, fact1090, fact1092⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1054) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1059) (dec_false fact1061) (dec_false fact1063) (dec_false fact1065) (dec_true fact1067) (dec_false fact1069) (dec_false fact1071) (dec_false fact1073) (dec_false fact1075) (dec_false fact1077) (dec_false fact1079) (dec_true fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1086) (dec_false fact1088) (dec_false fact1090) (dec_true fact1092)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1094, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared01.fact104, Shared01.fact107, Shared01.fact92, Shared01.fact108, fact1249, Shared01.fact109, Shared01.fact102, Shared01.fact72, Shared01.fact98, Shared01.fact77, Shared01.fact79, Shared01.fact88, Shared01.fact83, Shared01.fact93, Shared01.fact87, Shared01.fact81, Shared01.fact95, Shared01.fact110, Shared01.fact90, fact1085, Shared01.fact91, Shared01.fact99, Shared01.fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared01.fact104) (dec_false Shared01.fact107) (dec_false Shared01.fact92) (dec_false Shared01.fact108) (dec_true fact1249) (dec_false Shared01.fact109) (dec_false Shared01.fact102) (dec_false Shared01.fact72) (dec_true Shared01.fact98) (dec_false Shared01.fact77) (dec_false Shared01.fact79) (dec_false Shared01.fact88) (dec_false Shared01.fact83) (dec_false Shared01.fact93) (dec_false Shared01.fact87) (dec_true Shared01.fact81) (dec_false Shared01.fact95) (dec_false Shared01.fact110) (dec_false Shared01.fact90) (dec_true fact1085) (dec_false Shared01.fact91) (dec_false Shared01.fact99) (dec_true Shared01.fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared01.fact106, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1250, fact1251, fact1253, fact1257, fact1258, fact1252, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1276, fact1277, fact1278, fact1274, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1250) (dec_false fact1251) (dec_false fact1253) (dec_false fact1257) (dec_true fact1258) (dec_false fact1252) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_false fact1269) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1274) (dec_false fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1281, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1305, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1306, fact1307, fact1309, fact1313, fact1314, fact1308, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1332, fact1333, fact1334, fact1330, fact1335, fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1306) (dec_false fact1307) (dec_false fact1309) (dec_false fact1313) (dec_true fact1314) (dec_false fact1308) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_false fact1330) (dec_false fact1335) (dec_true fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1337, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1359) (dec_true fact1360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1361, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1362, fact1364, fact1366, fact1370, fact1363, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1365, fact1381, fact1385, fact1386, fact1387, fact1388, fact1383, fact1389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1362) (dec_false fact1364) (dec_false fact1366) (dec_false fact1370) (dec_false fact1363) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_true fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1365) (dec_false fact1381) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1383) (dec_true fact1389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1390, realises755⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_true fact1403) (dec_true fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1412) (dec_true fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1414, realises770⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1415, fact1416, fact1417, fact1418, fact1419, fact1421, fact1420, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_true fact1419) (dec_true fact1421) (dec_true fact1420) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426) (dec_true fact1427) (dec_true fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1436) (dec_true fact1437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1438, realises773⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_true fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_false fact1460) (dec_true fact1461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1462, realises817⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1463, fact1465, fact1467, fact1471, fact1464, fact1466, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1486, fact1487, fact1488, fact1489, fact1484, fact1490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1463) (dec_false fact1465) (dec_false fact1467) (dec_false fact1471) (dec_false fact1464) (dec_false fact1466) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_true fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1484) (dec_true fact1490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1491, realises824⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503) (dec_true fact1504) (dec_true fact1505) (dec_false fact1506) (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_true fact1514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1515, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1527) (dec_true fact1528) (dec_true fact1529) (dec_false fact1530) (dec_true fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1537) (dec_true fact1538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1539, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553) (dec_false fact1554) (dec_true fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_true fact1562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1563, realises841⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1587, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1588, fact1590, fact1592, fact1596, fact1589, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1591, fact1607, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1588) (dec_false fact1590) (dec_false fact1592) (dec_false fact1596) (dec_false fact1589) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_true fact1603) (dec_true fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1591) (dec_false fact1607) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1616, realises902⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1640, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1641, fact1643, fact1645, fact1649, fact1642, fact1644, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1641) (dec_false fact1643) (dec_false fact1645) (dec_false fact1649) (dec_false fact1642) (dec_false fact1644) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_true fact1655) (dec_true fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_false fact1660) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1669, realises965⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1203, fact1202, fact1206, fact1201, fact1209, fact1211, fact1213, fact1672, fact1673, fact1677, fact1676, fact1678, fact1681, fact1675, fact1682, fact1223, fact1683, fact1229, fact1684, fact1234, fact1685, fact1232, fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1203) (dec_true fact1202) (dec_true fact1206) (dec_true fact1201) (dec_true fact1209) (dec_true fact1211) (dec_true fact1213) (dec_false fact1672) (dec_false fact1673) (dec_false fact1677) (dec_false fact1676) (dec_false fact1678) (dec_false fact1681) (dec_false fact1675) (dec_false fact1682) (dec_true fact1223) (dec_false fact1683) (dec_false fact1229) (dec_false fact1684) (dec_true fact1234) (dec_true fact1685) (dec_true fact1232) (dec_true fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1240, realises1064⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
