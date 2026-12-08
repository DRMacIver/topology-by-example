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
  propLogic58 _ _ _ Shared02.fact229 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact1 : ¬(T1Space (sp27)) :=
  propLogic58 _ _ _ Shared02.fact230 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact225 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact3 : ¬(T2Space (sp27)) :=
  propLogic58 _ _ _ Shared02.fact231 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact221 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact224 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact228 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic58 _ _ _ Shared02.fact212 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact8 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic59 _ _ _ Shared00.fact167 Shared03.fact247 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact9 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic56 _ _ _ Shared02.fact227 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact214 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact154 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic57 _ _ _ fact11 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact159 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact14 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic57 _ _ _ fact13 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact15 : ¬(CompactSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact218 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact16 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact160 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact17 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic57 _ _ _ fact16 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact18 : ¬(PrespectralSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact19 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic52 _ _ _ Shared03.fact231 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact20 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic57 _ _ _ fact19 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact21 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact226 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact232 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact23 : ¬(Finite (sp27)) :=
  propLogic58 _ _ _ Shared02.fact222 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact24 : ¬(Countable (sp27)) :=
  propLogic58 _ _ _ Shared02.fact211 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact25 : ¬(FirstCountableTopology (sp54)) :=
  propLogic50 _ _ _ Shared00.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact26 : ¬(FirstCountableTopology (sp27)) :=
  propLogic57 _ _ _ fact25 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact27 : ¬(SecondCountableTopology (sp54)) :=
  propLogic50 _ _ _ Shared00.fact153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact28 : ¬(SecondCountableTopology (sp27)) :=
  propLogic57 _ _ _ fact27 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact29 : ¬(BaireSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact215 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact30 : T0Space (sp54) :=
  propLogic59 _ _ _ Shared00.fact170 Shared03.fact250 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact31 : T0Space (sp27) :=
  propLogic56 _ _ _ Shared02.fact209 fact30 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact32 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact169 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact33 : ¬(T1Space (sp43)) :=
  propLogic44 _ _ _ Shared00.fact171 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact34 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact165 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact35 : ¬(T2Space (sp43)) :=
  propLogic44 _ _ _ Shared00.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact36 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ Shared03.fact238 Shared02.fact22 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact37 : TopologyByExample.DSpace (sp43) :=
  propLogic55 _ _ _ Shared00.fact162 fact36 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact38 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact164 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact39 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact40 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic44 _ _ _ Shared00.fact151 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact41 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ Shared03.fact230 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact42 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact41 fact36 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact43 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic55 _ _ _ Shared00.fact167 fact42 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact44 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact155 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact45 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact154 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact46 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact159 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact47 : ¬(CompactSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact48 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact160 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact49 : ¬(PrespectralSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact161 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact50 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h103 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h105 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h105
  have h106 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h105
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h106
  have _h104 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h105
    let h_infinite := h106
    exact (inferInstance))
  propLogic62 _ _ _ _ _ Shared03.fact231 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact51 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic42 _ _ _ fact50 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact52 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact166 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact53 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact54 : ¬(Finite (sp43)) :=
  propLogic44 _ _ _ Shared00.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact55 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h117 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h119 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h119
  have h120 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h119
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h120
  have _h118 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h119
    let h_infinite := h120
    exact (inferInstance))
  propLogic52 _ _ _ Shared02.fact19 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact56 : ¬(Countable (sp43)) :=
  propLogic42 _ _ _ fact55 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact57 : ¬(FirstCountableTopology (sp43)) :=
  propLogic44 _ _ _ Shared00.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact58 : ¬(SecondCountableTopology (sp43)) :=
  propLogic44 _ _ _ Shared00.fact153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(BaireSpace (sp43)) :=
  propLogic44 _ _ _ Shared00.fact156 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ Shared03.fact250 Shared02.fact30 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact61 : T0Space (sp43) :=
  propLogic55 _ _ _ Shared00.fact170 fact60 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
private theorem fact63 : ¬(TopologyByExample.TDSpace (sp59)) :=
  have _h135 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h136 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact62 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact64 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic42 _ _ _ fact63 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact65 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem fact66 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact67 : ¬(T1Space (sp59)) :=
  have _h143 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h144 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact66 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact68 : ¬(T1Space (sp32)) :=
  propLogic42 _ _ _ fact67 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact69 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem fact70 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic22 _ _ _ fact69 fact65 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact71 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact72 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h153 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h154 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic48 _ _ _ fact71 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact73 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic42 _ _ _ fact72 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact74 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact75 : ¬(T2Space (sp59)) :=
  have _h161 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h162 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact74 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact76 : ¬(T2Space (sp32)) :=
  propLogic42 _ _ _ fact75 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact77 : ¬(TopologyByExample.DSpace (sp59)) :=
  have _h167 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h168 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact65 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact78 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic42 _ _ _ fact77 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact79 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  have _h173 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h174 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic40 _ _ _ _ _ fact70 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact80 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic42 _ _ _ fact79 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact81 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
private theorem fact82 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem fact83 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic11 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact84 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  have _h181 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h182 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact83 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact85 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic42 _ _ _ fact84 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact86 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact87 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
private theorem fact88 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic35 _ _ _ _ fact69 fact86 fact87 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h189 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h190 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact88 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact90 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic42 _ _ _ fact89 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact91 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
private theorem fact92 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h195 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h196 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic40 _ _ _ _ _ fact91 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact93 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic42 _ _ _ fact92 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact94 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic6 _ _ fact82 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact95 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact96 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h205 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h206 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact95 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact97 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic42 _ _ _ fact96 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact98 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h211 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h212 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact94 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact99 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic42 _ _ _ fact98 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact100 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic30 _ _ _ Shared01.fact282 fact81 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact101 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic55 _ _ _ Shared01.fact254 fact100 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact102 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem fact103 : ¬(CompactSpace (sp59)) :=
  have _h221 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h222 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact102 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact104 : ¬(CompactSpace (sp32)) :=
  propLogic42 _ _ _ fact103 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact105 : ¬(LocallyCompactSpace (sp59)) :=
  have _h227 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h228 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic48 _ _ _ fact82 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact106 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic42 _ _ _ fact105 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact107 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic6 _ _ fact82 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact108 : ¬(PrespectralSpace (sp59)) :=
  have _h235 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h236 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact107 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact109 : ¬(PrespectralSpace (sp32)) :=
  propLogic42 _ _ _ fact108 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact110 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h241 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h242 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic45 _ _ _ _ _ Shared01.fact277 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic42 _ _ _ fact110 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact112 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact113 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h249 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h250 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact112 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact114 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic42 _ _ _ fact113 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact115 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact116 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic11 _ _ _ fact69 fact115 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h259 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h260 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact116 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic42 _ _ _ fact117 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact119 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact120 : ¬(Finite (sp59)) :=
  have _h267 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h268 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact119 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact121 : ¬(Finite (sp32)) :=
  propLogic42 _ _ _ fact120 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact122 : ¬(Countable (sp59)) :=
  have _h273 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h274 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic42 _ _ _ fact87 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact123 : ¬(Countable (sp32)) :=
  propLogic42 _ _ _ fact122 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact124 : ¬(FirstCountableTopology (sp32)) :=
  propLogic44 _ _ _ Shared01.fact244 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact125 : ¬(SecondCountableTopology (sp32)) :=
  propLogic44 _ _ _ Shared01.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact126 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact127 : ¬(BaireSpace (sp59)) :=
  have _h283 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h284 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic47 _ _ _ _ _ _ _ fact126 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact128 : ¬(BaireSpace (sp32)) :=
  propLogic42 _ _ _ fact127 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact129 : T0Space (sp59) :=
  propLogic30 _ _ _ Shared01.fact292 fact69 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact130 : T0Space (sp32) :=
  propLogic55 _ _ _ Shared01.fact256 fact129 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact131 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic41 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp27)))
private theorem fact132 : ¬(T1Space (sp8)) :=
  have h295 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h295
  have _h294 : Nonempty (sp27) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have h299 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h299
  have _h298 : Nonempty (sp27) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact134 : ¬(T2Space (sp8)) :=
  have h303 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h303
  have _h302 : Nonempty (sp27) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact135 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic41 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact136 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic41 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact137 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic41 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact138 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic41 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact139 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic38 _ _ fact9 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact140 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic41 _ _ fact10 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact141 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic41 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact142 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic41 _ _ fact14 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact143 : CompactSpace (sp8) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact144 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic41 _ _ fact17 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact145 : ¬(PrespectralSpace (sp8)) :=
  propLogic41 _ _ fact18 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact146 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic41 _ _ fact20 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact147 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic41 _ _ fact21 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact148 : ¬(ZeroDimensionalSpace (sp8)) :=
  have h333 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h333
  have _h332 : Nonempty (sp27) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact149 : ¬(Finite (sp8)) :=
  propLogic41 _ _ fact23 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact150 : ¬(Countable (sp8)) :=
  propLogic41 _ _ fact24 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact151 : ¬(FirstCountableTopology (sp8)) :=
  propLogic41 _ _ fact26 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact152 : ¬(SecondCountableTopology (sp8)) :=
  propLogic41 _ _ fact28 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact153 : ¬(BaireSpace (sp8)) :=
  propLogic41 _ _ fact29 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact154 : T0Space (sp8) :=
  propLogic38 _ _ fact31 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact155 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic41 _ _ fact32 («conditional_rule.open-extension-t-d» (X := (sp43)))
private theorem fact156 : ¬(T1Space (sp22)) :=
  have h351 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h351
  have _h350 : Nonempty (sp43) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact157 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have h355 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h355
  have _h354 : Nonempty (sp43) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact158 : ¬(T2Space (sp22)) :=
  have h359 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h359
  have _h358 : Nonempty (sp43) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact159 : TopologyByExample.DSpace (sp22) :=
  propLogic38 _ _ fact37 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact160 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic41 _ _ fact38 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact161 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic41 _ _ fact39 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact162 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic41 _ _ fact40 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact163 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic38 _ _ fact43 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact164 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic41 _ _ fact44 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact165 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic41 _ _ fact45 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact166 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic41 _ _ fact46 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact167 : CompactSpace (sp22) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact168 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic41 _ _ fact48 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact169 : ¬(PrespectralSpace (sp22)) :=
  propLogic41 _ _ fact49 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact170 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic41 _ _ fact51 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact171 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic41 _ _ fact52 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact172 : ¬(ZeroDimensionalSpace (sp22)) :=
  have h389 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h389
  have _h388 : Nonempty (sp43) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact173 : ¬(Finite (sp22)) :=
  propLogic41 _ _ fact54 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact174 : ¬(Countable (sp22)) :=
  propLogic41 _ _ fact56 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact175 : ¬(FirstCountableTopology (sp22)) :=
  propLogic41 _ _ fact57 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact176 : ¬(SecondCountableTopology (sp22)) :=
  propLogic41 _ _ fact58 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact177 : ¬(BaireSpace (sp22)) :=
  propLogic41 _ _ fact59 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact178 : T0Space (sp22) :=
  propLogic38 _ _ fact61 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact179 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic41 _ _ fact64 («conditional_rule.open-extension-t-d» (X := (sp32)))
private theorem fact180 : ¬(T1Space (sp14)) :=
  have h407 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h407
  have _h406 : Nonempty (sp32) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact181 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have h411 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h411
  have _h410 : Nonempty (sp32) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact182 : ¬(T2Space (sp14)) :=
  have h415 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h415
  have _h414 : Nonempty (sp32) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact183 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic41 _ _ fact78 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact184 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic41 _ _ fact80 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact185 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic41 _ _ fact85 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact186 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic41 _ _ fact90 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact187 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic41 _ _ fact93 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact188 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic41 _ _ fact97 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact189 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic41 _ _ fact99 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact190 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic38 _ _ fact101 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact191 : CompactSpace (sp14) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact192 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic41 _ _ fact106 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact193 : ¬(PrespectralSpace (sp14)) :=
  propLogic41 _ _ fact109 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact194 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic41 _ _ fact111 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic41 _ _ fact114 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp14)) :=
  have h445 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h445
  have _h444 : Nonempty (sp32) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact197 : ¬(Finite (sp14)) :=
  propLogic41 _ _ fact121 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact198 : ¬(Countable (sp14)) :=
  propLogic41 _ _ fact123 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact199 : ¬(FirstCountableTopology (sp14)) :=
  propLogic41 _ _ fact124 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact200 : ¬(SecondCountableTopology (sp14)) :=
  propLogic41 _ _ fact125 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact201 : ¬(BaireSpace (sp14)) :=
  propLogic41 _ _ fact128 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact202 : T0Space (sp14) :=
  propLogic38 _ _ fact130 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact203 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact169 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact204 : ¬(T1Space (sp52)) :=
  propLogic42 _ _ _ Shared00.fact171 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact205 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact165 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact206 : ¬(T2Space (sp52)) :=
  propLogic42 _ _ _ Shared00.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact207 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic44 _ _ _ Shared02.fact221 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact208 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact164 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact209 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact210 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic42 _ _ _ Shared00.fact151 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact211 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic55 _ _ _ Shared02.fact227 Shared00.fact167 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact212 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact155 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact213 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact154 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact214 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact159 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact215 : ¬(CompactSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact216 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact160 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact217 : ¬(PrespectralSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact161 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact218 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic55 _ _ _ Shared02.fact217 Shared00.fact157 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact166 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact221 : ¬(Finite (sp52)) :=
  propLogic42 _ _ _ Shared00.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact222 : ¬(Countable (sp52)) :=
  propLogic44 _ _ _ Shared02.fact211 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact223 : ¬(FirstCountableTopology (sp52)) :=
  propLogic42 _ _ _ Shared00.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact224 : ¬(SecondCountableTopology (sp52)) :=
  propLogic42 _ _ _ Shared00.fact153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact225 : ¬(BaireSpace (sp52)) :=
  propLogic42 _ _ _ Shared00.fact156 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact226 : T0Space (sp52) :=
  propLogic55 _ _ _ Shared02.fact209 Shared00.fact170 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact227 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic42 _ _ _ Shared00.fact169 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact228 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic79 _ _ _ Shared02.fact53 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact229 : ¬(T1Space (sp36)) :=
  propLogic44 _ _ _ fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact230 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic79 _ _ _ Shared02.fact55 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact231 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic44 _ _ _ fact230 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact232 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic79 _ _ _ Shared02.fact60 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact233 : ¬(T2Space (sp36)) :=
  propLogic44 _ _ _ fact232 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact234 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
private theorem fact235 : TopologyByExample.DSpace (sp36) :=
  propLogic55 _ _ _ fact234 Shared00.fact162 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact236 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic42 _ _ _ Shared00.fact164 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact237 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic42 _ _ _ Shared00.fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact238 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic42 _ _ _ Shared00.fact151 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact239 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic78 _ _ _ Shared02.fact56 Shared01.fact121 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact240 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic55 _ _ _ fact239 Shared00.fact167 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact241 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic42 _ _ _ Shared00.fact155 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact242 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic42 _ _ _ Shared00.fact154 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact243 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic42 _ _ _ Shared00.fact159 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact244 : ¬(CompactSpace (sp36)) :=
  propLogic42 _ _ _ Shared00.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact245 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic42 _ _ _ Shared00.fact160 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact246 : ¬(PrespectralSpace (sp36)) :=
  propLogic42 _ _ _ Shared00.fact161 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact247 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
private theorem fact248 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic55 _ _ _ fact247 Shared00.fact157 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact249 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := TopologyByExample.DomainTheorySeedValues.eitherOr_not_noetherianSpace
private theorem fact250 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic44 _ _ _ fact249 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact251 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic79 _ _ _ Shared02.fact62 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact252 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic44 _ _ _ fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact253 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic6 _ _ fact249 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact254 : ¬(Finite (sp36)) :=
  propLogic44 _ _ _ fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic79 _ _ _ Shared02.fact46 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact256 : ¬(Countable (sp36)) :=
  propLogic44 _ _ _ fact255 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(FirstCountableTopology (sp36)) :=
  propLogic42 _ _ _ Shared00.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic79 _ _ _ Shared02.fact57 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact259 : ¬(SecondCountableTopology (sp36)) :=
  propLogic44 _ _ _ fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(BaireSpace (sp36)) :=
  propLogic42 _ _ _ Shared00.fact156 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic78 _ _ _ Shared02.fact50 Shared01.fact120 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact262 : T0Space (sp36) :=
  propLogic55 _ _ _ fact261 Shared00.fact170 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic42 _ _ _ fact62 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact264 : ¬(T1Space (sp55)) :=
  propLogic42 _ _ _ fact66 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact265 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic42 _ _ _ fact71 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact266 : ¬(T2Space (sp55)) :=
  propLogic42 _ _ _ fact74 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact267 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic42 _ _ _ fact65 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact268 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic42 _ _ _ fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact269 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic42 _ _ _ fact83 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact270 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic42 _ _ _ fact88 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact271 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic42 _ _ _ fact91 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact272 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic42 _ _ _ fact95 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact273 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic42 _ _ _ fact94 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact274 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic55 _ _ _ Shared01.fact254 fact81 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact275 : ¬(CompactSpace (sp55)) :=
  propLogic42 _ _ _ fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact276 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic42 _ _ _ fact82 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact277 : ¬(PrespectralSpace (sp55)) :=
  propLogic42 _ _ _ fact107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact278 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem fact279 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic55 _ _ _ Shared01.fact250 fact278 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact280 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic42 _ _ _ fact112 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic42 _ _ _ fact116 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact282 : ¬(Finite (sp55)) :=
  propLogic42 _ _ _ fact119 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact283 : ¬(Countable (sp55)) :=
  propLogic42 _ _ _ fact87 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact284 : ¬(FirstCountableTopology (sp55)) :=
  propLogic44 _ _ _ Shared01.fact244 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact285 : ¬(SecondCountableTopology (sp55)) :=
  propLogic44 _ _ _ Shared01.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact286 : ¬(BaireSpace (sp55)) :=
  propLogic42 _ _ _ fact126 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact287 : T0Space (sp55) :=
  propLogic55 _ _ _ Shared01.fact256 fact69 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact288 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic41 _ _ fact203 («conditional_rule.open-extension-t-d» (X := (sp52)))
private theorem fact289 : ¬(T1Space (sp31)) :=
  have h625 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h625
  have _h624 : Nonempty (sp52) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact290 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have h629 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h629
  have _h628 : Nonempty (sp52) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact291 : ¬(T2Space (sp31)) :=
  have h633 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h633
  have _h632 : Nonempty (sp52) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact292 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic41 _ _ fact207 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact293 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic41 _ _ fact208 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact294 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic41 _ _ fact209 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact295 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic41 _ _ fact210 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact296 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic38 _ _ fact211 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact297 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic41 _ _ fact212 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact298 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic41 _ _ fact213 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact299 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic41 _ _ fact214 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact300 : CompactSpace (sp31) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact301 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic41 _ _ fact216 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact302 : ¬(PrespectralSpace (sp31)) :=
  propLogic41 _ _ fact217 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact303 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic38 _ _ fact218 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact304 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic41 _ _ fact219 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact305 : ¬(ZeroDimensionalSpace (sp31)) :=
  have h663 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h663
  have _h662 : Nonempty (sp52) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact306 : ¬(Finite (sp31)) :=
  propLogic41 _ _ fact221 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact307 : ¬(Countable (sp31)) :=
  propLogic41 _ _ fact222 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact308 : ¬(FirstCountableTopology (sp31)) :=
  propLogic41 _ _ fact223 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact309 : ¬(SecondCountableTopology (sp31)) :=
  propLogic41 _ _ fact224 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact310 : ¬(BaireSpace (sp31)) :=
  propLogic41 _ _ fact225 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact311 : T0Space (sp31) :=
  propLogic38 _ _ fact226 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact312 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic41 _ _ fact227 («conditional_rule.open-extension-t-d» (X := (sp36)))
private theorem fact313 : ¬(T1Space (sp18)) :=
  have h682 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h682
  have h681 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h681
  have _h680 : Nonempty (sp36) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact314 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h687 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h687
  have h686 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h686
  have _h685 : Nonempty (sp36) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact315 : ¬(T2Space (sp18)) :=
  have h692 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h692
  have h691 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h691
  have _h690 : Nonempty (sp36) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact316 : TopologyByExample.DSpace (sp18) :=
  propLogic38 _ _ fact235 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact317 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic41 _ _ fact236 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact318 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic41 _ _ fact237 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact319 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic41 _ _ fact238 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact320 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic38 _ _ fact240 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact321 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic41 _ _ fact241 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact322 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic41 _ _ fact242 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact323 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic41 _ _ fact243 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact324 : CompactSpace (sp18) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact325 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic41 _ _ fact245 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact326 : ¬(PrespectralSpace (sp18)) :=
  propLogic41 _ _ fact246 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact327 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic38 _ _ fact248 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact328 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic41 _ _ fact250 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h723 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h723
  have h722 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h722
  have _h721 : Nonempty (sp36) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact330 : ¬(Finite (sp18)) :=
  propLogic41 _ _ fact254 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact331 : ¬(Countable (sp18)) :=
  propLogic41 _ _ fact256 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact332 : ¬(FirstCountableTopology (sp18)) :=
  propLogic41 _ _ fact257 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact333 : ¬(SecondCountableTopology (sp18)) :=
  propLogic41 _ _ fact259 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact334 : ¬(BaireSpace (sp18)) :=
  propLogic41 _ _ fact260 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact335 : T0Space (sp18) :=
  propLogic38 _ _ fact262 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact336 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic41 _ _ fact263 («conditional_rule.open-extension-t-d» (X := (sp55)))
private theorem fact337 : ¬(T1Space (sp35)) :=
  have h741 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h741
  have _h740 : Nonempty (sp55) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact338 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have h745 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h745
  have _h744 : Nonempty (sp55) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact339 : ¬(T2Space (sp35)) :=
  have h749 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h749
  have _h748 : Nonempty (sp55) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact340 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic41 _ _ fact267 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact341 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic41 _ _ fact268 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact342 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic41 _ _ fact269 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact343 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic41 _ _ fact270 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact344 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic41 _ _ fact271 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact345 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic41 _ _ fact272 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact346 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic41 _ _ fact273 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact347 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic38 _ _ fact274 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact348 : CompactSpace (sp35) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact349 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic41 _ _ fact276 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact350 : ¬(PrespectralSpace (sp35)) :=
  propLogic41 _ _ fact277 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact351 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic38 _ _ fact279 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact352 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic41 _ _ fact280 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp35)) :=
  have h779 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h779
  have _h778 : Nonempty (sp55) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact354 : ¬(Finite (sp35)) :=
  propLogic41 _ _ fact282 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact355 : ¬(Countable (sp35)) :=
  propLogic41 _ _ fact283 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact356 : ¬(FirstCountableTopology (sp35)) :=
  propLogic41 _ _ fact284 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact357 : ¬(SecondCountableTopology (sp35)) :=
  propLogic41 _ _ fact285 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact358 : ¬(BaireSpace (sp35)) :=
  propLogic41 _ _ fact286 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact359 : T0Space (sp35) :=
  propLogic38 _ _ fact287 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact360 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact169 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact361 : ¬(T1Space (sp28)) :=
  propLogic44 _ _ _ Shared00.fact171 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact362 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact165 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact363 : ¬(T2Space (sp28)) :=
  propLogic44 _ _ _ Shared00.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact364 : ¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ Shared00.fact186 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact365 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic42 _ _ _ fact364 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact366 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact164 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact367 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact368 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic44 _ _ _ Shared00.fact151 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact369 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic55 _ _ _ Shared03.fact247 Shared00.fact190 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact370 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic55 _ _ _ Shared00.fact167 fact369 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact371 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact155 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact372 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact154 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact373 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact159 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(CompactSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact160 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact376 : ¬(PrespectralSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact161 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ Shared03.fact231 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact378 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic42 _ _ _ fact377 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact166 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(Finite (sp28)) :=
  propLogic44 _ _ _ Shared00.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact382 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic55 _ _ _ Shared03.fact237 Shared00.fact185 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact383 : Countable (sp28) :=
  propLogic55 _ _ _ Shared00.fact152 fact382 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(FirstCountableTopology (sp28)) :=
  propLogic44 _ _ _ Shared00.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(SecondCountableTopology (sp28)) :=
  propLogic44 _ _ _ Shared00.fact153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(BaireSpace (sp28)) :=
  propLogic44 _ _ _ Shared00.fact156 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact387 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic55 _ _ _ Shared03.fact250 Shared00.fact192 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : T0Space (sp28) :=
  propLogic55 _ _ _ Shared00.fact170 fact387 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact169 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact390 : ¬(T1Space (sp54)) :=
  propLogic50 _ _ _ Shared00.fact171 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact391 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact165 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact392 : ¬(T2Space (sp54)) :=
  propLogic50 _ _ _ Shared00.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact393 : TopologyByExample.DSpace (sp54) :=
  propLogic59 _ _ _ Shared00.fact162 Shared03.fact238 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact394 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact164 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact395 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact396 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic50 _ _ _ Shared00.fact151 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact397 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact155 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact398 : ¬(CompactSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact399 : ¬(PrespectralSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact161 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact400 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact166 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact401 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact402 : ¬(Finite (sp54)) :=
  propLogic50 _ _ _ Shared00.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact403 : Countable (sp54) :=
  propLogic59 _ _ _ Shared00.fact152 Shared03.fact237 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact404 : ¬(BaireSpace (sp54)) :=
  propLogic50 _ _ _ Shared00.fact156 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact405 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic41 _ _ fact360 («conditional_rule.open-extension-t-d» (X := (sp28)))
private theorem fact406 : ¬(T1Space (sp9)) :=
  have h887 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h887
  have _h886 : Nonempty (sp28) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have h891 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h891
  have _h890 : Nonempty (sp28) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact408 : ¬(T2Space (sp9)) :=
  have h895 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h895
  have _h894 : Nonempty (sp28) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact409 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic41 _ _ fact365 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact410 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic41 _ _ fact366 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic41 _ _ fact367 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact412 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic41 _ _ fact368 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact413 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic38 _ _ fact370 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact414 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic41 _ _ fact371 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact415 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic41 _ _ fact372 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact416 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic41 _ _ fact373 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact417 : CompactSpace (sp9) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact418 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic41 _ _ fact375 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact419 : ¬(PrespectralSpace (sp9)) :=
  propLogic41 _ _ fact376 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact420 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic41 _ _ fact378 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic41 _ _ fact379 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp9)) :=
  have h925 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h925
  have _h924 : Nonempty (sp28) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact423 : ¬(Finite (sp9)) :=
  propLogic41 _ _ fact381 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact424 : Countable (sp9) :=
  propLogic38 _ _ fact383 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact425 : ¬(FirstCountableTopology (sp9)) :=
  propLogic41 _ _ fact384 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact426 : ¬(SecondCountableTopology (sp9)) :=
  propLogic41 _ _ fact385 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact427 : ¬(BaireSpace (sp9)) :=
  propLogic41 _ _ fact386 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact428 : T0Space (sp9) :=
  propLogic38 _ _ fact388 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact429 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic41 _ _ fact389 («conditional_rule.open-extension-t-d» (X := (sp54)))
private theorem fact430 : ¬(T1Space (sp34)) :=
  have h943 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h943
  have _h942 : Nonempty (sp54) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have h947 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h947
  have _h946 : Nonempty (sp54) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact432 : ¬(T2Space (sp34)) :=
  have h951 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h951
  have _h950 : Nonempty (sp54) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact433 : TopologyByExample.DSpace (sp34) :=
  propLogic38 _ _ fact393 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact434 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic41 _ _ fact394 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact435 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic41 _ _ fact395 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact436 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic41 _ _ fact396 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact437 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic38 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic41 _ _ fact397 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact439 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic41 _ _ fact11 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact440 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic41 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact441 : CompactSpace (sp34) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact442 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic41 _ _ fact16 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact443 : ¬(PrespectralSpace (sp34)) :=
  propLogic41 _ _ fact399 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact444 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic41 _ _ fact19 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic41 _ _ fact400 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp34)) :=
  have h981 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h981
  have _h980 : Nonempty (sp54) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact447 : ¬(Finite (sp34)) :=
  propLogic41 _ _ fact402 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact448 : Countable (sp34) :=
  propLogic38 _ _ fact403 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact449 : ¬(FirstCountableTopology (sp34)) :=
  propLogic41 _ _ fact25 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact450 : ¬(SecondCountableTopology (sp34)) :=
  propLogic41 _ _ fact27 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact451 : ¬(BaireSpace (sp34)) :=
  propLogic41 _ _ fact404 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact452 : T0Space (sp34) :=
  propLogic38 _ _ fact30 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact453 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact169 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact454 : ¬(T1Space (sp65)) :=
  propLogic42 _ _ _ Shared00.fact171 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact455 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact165 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact456 : ¬(T2Space (sp65)) :=
  propLogic42 _ _ _ Shared00.fact172 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact457 : TopologyByExample.DSpace (sp65) :=
  propLogic55 _ _ _ Shared00.fact223 Shared00.fact162 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact458 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact164 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact459 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact168 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact460 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic42 _ _ _ Shared00.fact151 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact461 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic44 _ _ _ Shared00.fact228 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact462 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact155 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact463 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact154 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact464 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact159 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact465 : ¬(CompactSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact158 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact466 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact160 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact467 : ¬(PrespectralSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact161 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact468 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic55 _ _ _ Shared00.fact213 Shared00.fact157 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact469 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact166 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact470 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact174 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact471 : ¬(Finite (sp65)) :=
  propLogic42 _ _ _ Shared00.fact163 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact472 : Countable (sp65) :=
  propLogic55 _ _ _ Shared00.fact205 Shared00.fact152 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact473 : ¬(FirstCountableTopology (sp65)) :=
  propLogic42 _ _ _ Shared00.fact150 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact474 : ¬(SecondCountableTopology (sp65)) :=
  propLogic42 _ _ _ Shared00.fact153 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact475 : ¬(BaireSpace (sp65)) :=
  propLogic42 _ _ _ Shared00.fact156 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact476 : T0Space (sp65) :=
  propLogic55 _ _ _ Shared00.fact230 Shared00.fact170 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact477 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact169 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact478 : ¬(T1Space (sp53)) :=
  propLogic50 _ _ _ Shared00.fact171 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact479 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact165 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact480 : ¬(T2Space (sp53)) :=
  propLogic50 _ _ _ Shared00.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact481 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic52 _ _ _ Shared00.fact186 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact482 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact164 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact483 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact484 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic50 _ _ _ Shared00.fact151 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact485 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic59 _ _ _ Shared00.fact167 Shared00.fact190 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact486 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact155 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact487 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact154 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact488 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact159 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact489 : ¬(CompactSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact490 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact160 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact491 : ¬(PrespectralSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact161 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic59 _ _ _ Shared00.fact157 Shared00.fact180 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact166 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(Finite (sp53)) :=
  propLogic50 _ _ _ Shared00.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact496 : Countable (sp53) :=
  propLogic59 _ _ _ Shared00.fact152 Shared00.fact185 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(FirstCountableTopology (sp53)) :=
  propLogic50 _ _ _ Shared00.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact498 : ¬(SecondCountableTopology (sp53)) :=
  propLogic50 _ _ _ Shared00.fact153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : ¬(BaireSpace (sp53)) :=
  propLogic50 _ _ _ Shared00.fact156 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : T0Space (sp53) :=
  propLogic59 _ _ _ Shared00.fact170 Shared00.fact192 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic41 _ _ fact453 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact502 : ¬(T1Space (sp51)) :=
  have h1095 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1095
  have _h1094 : Nonempty (sp65) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact503 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have h1099 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1099
  have _h1098 : Nonempty (sp65) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact504 : ¬(T2Space (sp51)) :=
  have h1103 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1103
  have _h1102 : Nonempty (sp65) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact505 : TopologyByExample.DSpace (sp51) :=
  propLogic38 _ _ fact457 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact506 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic41 _ _ fact458 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact507 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic41 _ _ fact459 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact508 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic41 _ _ fact460 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact509 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic41 _ _ fact461 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact510 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic41 _ _ fact462 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact511 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic41 _ _ fact463 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact512 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic41 _ _ fact464 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact513 : CompactSpace (sp51) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact514 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic41 _ _ fact466 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact515 : ¬(PrespectralSpace (sp51)) :=
  propLogic41 _ _ fact467 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact516 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic38 _ _ fact468 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact517 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic41 _ _ fact469 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact518 : ¬(ZeroDimensionalSpace (sp51)) :=
  have h1133 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1133
  have _h1132 : Nonempty (sp65) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact519 : ¬(Finite (sp51)) :=
  propLogic41 _ _ fact471 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact520 : Countable (sp51) :=
  propLogic38 _ _ fact472 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact521 : ¬(FirstCountableTopology (sp51)) :=
  propLogic41 _ _ fact473 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact522 : ¬(SecondCountableTopology (sp51)) :=
  propLogic41 _ _ fact474 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact523 : ¬(BaireSpace (sp51)) :=
  propLogic41 _ _ fact475 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact524 : T0Space (sp51) :=
  propLogic38 _ _ fact476 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact525 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic41 _ _ fact477 («conditional_rule.open-extension-t-d» (X := (sp53)))
private theorem fact526 : ¬(T1Space (sp33)) :=
  have h1151 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1151
  have _h1150 : Nonempty (sp53) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact527 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have h1155 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1155
  have _h1154 : Nonempty (sp53) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact528 : ¬(T2Space (sp33)) :=
  have h1159 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1159
  have _h1158 : Nonempty (sp53) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact529 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic41 _ _ fact481 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact530 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic41 _ _ fact482 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact531 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic41 _ _ fact483 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact532 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic41 _ _ fact484 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact533 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic38 _ _ fact485 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact534 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic41 _ _ fact486 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact535 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic41 _ _ fact487 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact536 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic41 _ _ fact488 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact537 : CompactSpace (sp33) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact538 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic41 _ _ fact490 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact539 : ¬(PrespectralSpace (sp33)) :=
  propLogic41 _ _ fact491 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact540 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic38 _ _ fact492 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact541 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic41 _ _ fact493 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact542 : ¬(ZeroDimensionalSpace (sp33)) :=
  have h1189 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1189
  have _h1188 : Nonempty (sp53) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact543 : ¬(Finite (sp33)) :=
  propLogic41 _ _ fact495 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact544 : Countable (sp33) :=
  propLogic38 _ _ fact496 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact545 : ¬(FirstCountableTopology (sp33)) :=
  propLogic41 _ _ fact497 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact546 : ¬(SecondCountableTopology (sp33)) :=
  propLogic41 _ _ fact498 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact547 : ¬(BaireSpace (sp33)) :=
  propLogic41 _ _ fact499 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact548 : T0Space (sp33) :=
  propLogic38 _ _ fact500 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact549 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic41 _ _ Shared00.fact169 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact550 : ¬(T1Space (sp61)) :=
  have _h1206 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact551 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1209 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact552 : ¬(T2Space (sp61)) :=
  have _h1212 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact553 : TopologyByExample.DSpace (sp61) :=
  propLogic38 _ _ Shared00.fact162 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact554 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic41 _ _ Shared00.fact164 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact555 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic41 _ _ Shared00.fact168 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact556 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic41 _ _ Shared00.fact151 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact557 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic38 _ _ Shared00.fact167 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact558 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic41 _ _ Shared00.fact155 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact559 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic41 _ _ Shared00.fact154 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact560 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic41 _ _ Shared00.fact159 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact561 : CompactSpace (sp61) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact562 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic41 _ _ Shared00.fact160 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact563 : ¬(PrespectralSpace (sp61)) :=
  propLogic41 _ _ Shared00.fact161 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact564 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic38 _ _ Shared00.fact157 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact565 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic41 _ _ Shared00.fact166 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact566 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1241 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact567 : ¬(Finite (sp61)) :=
  propLogic41 _ _ Shared00.fact163 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact568 : Countable (sp61) :=
  propLogic38 _ _ Shared00.fact152 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact569 : ¬(FirstCountableTopology (sp61)) :=
  propLogic41 _ _ Shared00.fact150 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact570 : ¬(SecondCountableTopology (sp61)) :=
  propLogic41 _ _ Shared00.fact153 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact571 : ¬(BaireSpace (sp61)) :=
  propLogic41 _ _ Shared00.fact156 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact572 : T0Space (sp61) :=
  propLogic38 _ _ Shared00.fact170 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact573 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic42 _ _ _ fact63 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact574 : ¬(T1Space (sp44)) :=
  propLogic42 _ _ _ fact67 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact575 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic42 _ _ _ fact72 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact576 : ¬(T2Space (sp44)) :=
  propLogic42 _ _ _ fact75 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact577 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic42 _ _ _ fact77 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact578 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic42 _ _ _ fact79 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact579 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic42 _ _ _ fact84 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact580 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic44 _ _ _ Shared02.fact96 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact581 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic44 _ _ _ Shared02.fact118 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact582 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic44 _ _ _ Shared02.fact103 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact583 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic44 _ _ _ Shared02.fact105 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact584 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic55 _ _ _ Shared02.fact111 fact100 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact585 : ¬(CompactSpace (sp44)) :=
  propLogic44 _ _ _ Shared02.fact107 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact586 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic42 _ _ _ fact105 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact587 : ¬(PrespectralSpace (sp44)) :=
  propLogic44 _ _ _ Shared02.fact102 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact588 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic42 _ _ _ fact110 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact589 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic44 _ _ _ Shared02.fact117 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact590 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic44 _ _ _ Shared02.fact101 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact591 : ¬(Finite (sp44)) :=
  propLogic44 _ _ _ Shared02.fact115 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact592 : ¬(Countable (sp44)) :=
  propLogic44 _ _ _ Shared02.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact593 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact594 : FirstCountableTopology (sp59) :=
  propLogic30 _ _ _ Shared01.fact287 fact593 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact595 : FirstCountableTopology (sp44) :=
  propLogic55 _ _ _ Shared02.fact116 fact594 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact596 : ¬(SecondCountableTopology (sp44)) :=
  propLogic44 _ _ _ Shared02.fact119 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact597 : ¬(BaireSpace (sp44)) :=
  propLogic42 _ _ _ fact127 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact598 : T0Space (sp44) :=
  propLogic55 _ _ _ Shared02.fact120 fact129 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact599 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic41 _ _ fact573 («conditional_rule.open-extension-t-d» (X := (sp44)))
private theorem fact600 : ¬(T1Space (sp23)) :=
  have h1311 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1311
  have _h1310 : Nonempty (sp44) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact601 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have h1315 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1315
  have _h1314 : Nonempty (sp44) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact602 : ¬(T2Space (sp23)) :=
  have h1319 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1319
  have _h1318 : Nonempty (sp44) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact603 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic41 _ _ fact577 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact604 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic41 _ _ fact578 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact605 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic41 _ _ fact579 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact606 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic41 _ _ fact580 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact607 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic41 _ _ fact581 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact608 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic41 _ _ fact582 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact609 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic41 _ _ fact583 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact610 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic38 _ _ fact584 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact611 : CompactSpace (sp23) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact612 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic41 _ _ fact586 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact613 : ¬(PrespectralSpace (sp23)) :=
  propLogic41 _ _ fact587 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact614 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic41 _ _ fact588 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact615 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic41 _ _ fact589 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact616 : ¬(ZeroDimensionalSpace (sp23)) :=
  have h1349 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1349
  have _h1348 : Nonempty (sp44) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact617 : ¬(Finite (sp23)) :=
  propLogic41 _ _ fact591 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact618 : ¬(Countable (sp23)) :=
  propLogic41 _ _ fact592 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact619 : FirstCountableTopology (sp23) :=
  propLogic38 _ _ fact595 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact620 : ¬(SecondCountableTopology (sp23)) :=
  propLogic41 _ _ fact596 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact621 : ¬(BaireSpace (sp23)) :=
  propLogic41 _ _ fact597 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact622 : T0Space (sp23) :=
  propLogic38 _ _ fact598 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact623 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1366 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1366
  have _h1365 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1366
    exact (inferInstance))
  have _h1367 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact165 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact624 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic42 _ _ _ fact623 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact625 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1373 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1373
  have _h1372 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1373
    exact (inferInstance))
  have _h1374 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact185 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact626 : ¬(T1Space (sp15)) :=
  propLogic42 _ _ _ fact625 («conditional_rule.sum-t1» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact627 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1380 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1380
  have _h1379 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1380
    exact (inferInstance))
  have _h1381 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact628 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic42 _ _ _ fact627 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact629 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1387 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1387
  have _h1386 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1387
    exact (inferInstance))
  have _h1388 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic50 _ _ _ Shared00.fact46 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact630 : ¬(T2Space (sp15)) :=
  propLogic42 _ _ _ fact629 («conditional_rule.sum-t2» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact631 : TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ Shared03.fact108 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact632 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact24 Shared01.fact170 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact633 : TopologyByExample.DSpace (sp15) :=
  propLogic55 _ _ _ fact631 fact632 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact634 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1400 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1400
  have _h1399 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1400
    exact (inferInstance))
  have _h1401 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ _ _ Shared00.fact25 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact635 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic42 _ _ _ fact634 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact636 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1407 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1407
  have _h1406 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1407
    exact (inferInstance))
  have _h1408 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic50 _ _ _ Shared00.fact26 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact637 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic42 _ _ _ fact636 («conditional_rule.sum-sober» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact638 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1414 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1414
  have _h1413 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1414
    exact (inferInstance))
  have _h1415 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic50 _ _ _ Shared00.fact22 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact639 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic42 _ _ _ fact638 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact640 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1421 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1421
  have _h1420 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1421
    exact (inferInstance))
  have _h1422 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic49 _ _ _ _ _ Shared00.fact45 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact641 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic42 _ _ _ fact640 («conditional_rule.sum-scott» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact642 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1428 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1428
  have _h1427 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1428
    exact (inferInstance))
  have _h1429 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic50 _ _ _ Shared00.fact28 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact643 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic42 _ _ _ fact642 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact644 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1435 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1435
  have _h1434 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1435
    exact (inferInstance))
  have _h1436 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic50 _ _ _ Shared00.fact27 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact645 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic42 _ _ _ fact644 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact646 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ Shared03.fact107 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact647 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared01.fact178 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact648 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic55 _ _ _ fact646 fact647 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ Shared03.fact92 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact650 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared01.fact176 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact651 : CompactSpace (sp15) :=
  propLogic55 _ _ _ fact649 fact650 («conditional_rule.sum-compact» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ Shared03.fact106 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact653 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact37 Shared01.fact169 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact654 : LocallyCompactSpace (sp15) :=
  propLogic55 _ _ _ fact652 fact653 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : ¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1459 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1460 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact105 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact656 : ¬(PrespectralSpace (sp15)) :=
  propLogic44 _ _ _ fact655 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1465 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1466 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic74 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact658 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic44 _ _ _ fact657 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1471 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1472 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic42 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic44 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1478 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1478
  have _h1477 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1478
    exact (inferInstance))
  have _h1479 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic50 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact662 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic42 _ _ _ fact661 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1485 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1485
  have _h1484 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1485
    exact (inferInstance))
  have _h1486 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic50 _ _ _ Shared00.fact40 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact664 : ¬(Finite (sp15)) :=
  propLogic42 _ _ _ fact663 («conditional_rule.sum-finite» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : ¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1491 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1492 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic42 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact666 : ¬(Countable (sp15)) :=
  propLogic44 _ _ _ fact665 («conditional_rule.sum-countable» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ Shared03.fact111 Shared03.fact44 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact668 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact42 Shared01.fact182 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact669 : FirstCountableTopology (sp15) :=
  propLogic55 _ _ _ fact667 fact668 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1503 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ Shared03.fact109 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact671 : ¬(SecondCountableTopology (sp15)) :=
  propLogic44 _ _ _ fact670 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1509 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1509
  have _h1508 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1509
    exact (inferInstance))
  have _h1510 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic53 _ _ _ _ _ _ _ Shared00.fact32 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact673 : ¬(BaireSpace (sp15)) :=
  propLogic42 _ _ _ fact672 («conditional_rule.sum-baire» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact674 : T0Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ Shared03.fact115 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact675 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact39 Shared01.fact164 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact676 : T0Space (sp15) :=
  propLogic55 _ _ _ fact674 fact675 («conditional_rule.sum-t0» (X := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact677 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact44 Shared03.fact195 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact678 : TopologyByExample.TDSpace (sp40) :=
  propLogic56 _ _ _ Shared03.fact89 fact677 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact679 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1526 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1526
  have _h1525 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1526
    exact (inferInstance))
  have _h1527 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact196 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact680 : ¬(T1Space (sp40)) :=
  propLogic57 _ _ _ fact679 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact681 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1533 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1533
  have _h1532 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1533
    exact (inferInstance))
  have _h1534 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact682 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic57 _ _ _ fact681 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact683 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1540 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1540
  have _h1539 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1540
    exact (inferInstance))
  have _h1541 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared00.fact46 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact684 : ¬(T2Space (sp40)) :=
  propLogic57 _ _ _ fact683 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact685 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact24 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact686 : TopologyByExample.DSpace (sp40) :=
  propLogic56 _ _ _ Shared03.fact108 fact685 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact687 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1551 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1551
  have _h1550 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1551
    exact (inferInstance))
  have _h1552 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ _ _ Shared00.fact25 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact688 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic57 _ _ _ fact687 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact689 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1558 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1558
  have _h1557 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1558
    exact (inferInstance))
  have _h1559 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared00.fact26 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact690 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic57 _ _ _ fact689 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact691 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic58 _ _ _ Shared03.fact88 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact692 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic58 _ _ _ Shared03.fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact693 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic58 _ _ _ Shared03.fact91 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact694 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic58 _ _ _ Shared03.fact90 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact695 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact185 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact696 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic56 _ _ _ Shared03.fact107 fact695 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact697 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact698 : CompactSpace (sp40) :=
  propLogic56 _ _ _ Shared03.fact92 fact697 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact699 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact37 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact700 : LocallyCompactSpace (sp40) :=
  propLogic56 _ _ _ Shared03.fact106 fact699 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact701 : ¬(PrespectralSpace (sp40)) :=
  propLogic58 _ _ _ Shared03.fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact702 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1587 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1587
  have _h1586 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1587
    exact (inferInstance))
  have _h1588 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact181 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact703 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic57 _ _ _ fact702 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact704 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic58 _ _ _ Shared03.fact113 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact705 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic58 _ _ _ Shared03.fact104 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact706 : ¬(Finite (sp40)) :=
  propLogic58 _ _ _ Shared03.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact707 : ¬(Countable (sp40)) :=
  propLogic58 _ _ _ Shared03.fact86 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact708 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact42 Shared03.fact189 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact709 : FirstCountableTopology (sp40) :=
  propLogic56 _ _ _ Shared03.fact111 fact708 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact710 : ¬(SecondCountableTopology (sp40)) :=
  propLogic58 _ _ _ Shared03.fact109 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact711 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1608 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1608
  have _h1607 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1608
    exact (inferInstance))
  have _h1609 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ _ _ _ _ Shared00.fact32 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact712 : ¬(BaireSpace (sp40)) :=
  propLogic57 _ _ _ fact711 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact713 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic1 _ _ _ Shared00.fact39 Shared03.fact194 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact714 : T0Space (sp40) :=
  propLogic56 _ _ _ Shared03.fact115 fact713 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact715 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact44 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact716 : TopologyByExample.TDSpace (sp46) :=
  propLogic56 _ _ _ Shared03.fact89 fact715 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact717 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact23 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact718 : T1Space (sp46) :=
  propLogic56 _ _ _ Shared03.fact82 fact717 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact719 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1627 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1627
  have _h1626 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1627
    exact (inferInstance))
  have _h1628 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic61 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact720 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic57 _ _ _ fact719 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact721 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1634 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1634
  have _h1633 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1634
    exact (inferInstance))
  have _h1635 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact722 : ¬(T2Space (sp46)) :=
  propLogic57 _ _ _ fact721 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact723 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact24 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact724 : TopologyByExample.DSpace (sp46) :=
  propLogic56 _ _ _ Shared03.fact108 fact723 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact725 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1645 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1645
  have _h1644 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1645
    exact (inferInstance))
  have _h1646 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ _ _ Shared00.fact25 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact726 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic57 _ _ _ fact725 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact727 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1652 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1652
  have _h1651 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1652
    exact (inferInstance))
  have _h1653 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ Shared00.fact26 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact728 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic57 _ _ _ fact727 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact729 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic58 _ _ _ Shared03.fact88 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact730 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact731 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact91 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact732 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact90 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact733 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact734 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic56 _ _ _ Shared03.fact107 fact733 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact735 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact736 : CompactSpace (sp46) :=
  propLogic56 _ _ _ Shared03.fact92 fact735 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact737 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact37 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact738 : LocallyCompactSpace (sp46) :=
  propLogic56 _ _ _ Shared03.fact106 fact737 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact739 : ¬(PrespectralSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact740 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1681 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1681
  have _h1680 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1681
    exact (inferInstance))
  have _h1682 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact741 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic57 _ _ _ fact740 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact742 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact113 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact743 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic58 _ _ _ Shared03.fact104 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact744 : ¬(Finite (sp46)) :=
  propLogic58 _ _ _ Shared03.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact745 : ¬(Countable (sp46)) :=
  propLogic58 _ _ _ Shared03.fact86 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact746 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact42 Shared03.fact44 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact747 : FirstCountableTopology (sp46) :=
  propLogic56 _ _ _ Shared03.fact111 fact746 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact748 : ¬(SecondCountableTopology (sp46)) :=
  propLogic58 _ _ _ Shared03.fact109 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact749 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1702 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1702
  have _h1701 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1702
    exact (inferInstance))
  have _h1703 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ _ _ Shared00.fact32 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact750 : ¬(BaireSpace (sp46)) :=
  propLogic57 _ _ _ fact749 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact751 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact39 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact752 : T0Space (sp46) :=
  propLogic56 _ _ _ Shared03.fact115 fact751 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact753 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic42 _ _ _ fact62 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact754 : ¬(T1Space (sp63)) :=
  propLogic42 _ _ _ fact66 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact755 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic42 _ _ _ fact71 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact756 : ¬(T2Space (sp63)) :=
  propLogic42 _ _ _ fact74 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact757 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic42 _ _ _ fact65 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact758 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic42 _ _ _ fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact759 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic42 _ _ _ fact83 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact760 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic42 _ _ _ fact88 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact761 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic42 _ _ _ fact91 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact762 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic42 _ _ _ fact95 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact763 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic42 _ _ _ fact94 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact764 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic55 _ _ _ Shared02.fact111 fact81 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact765 : ¬(CompactSpace (sp63)) :=
  propLogic42 _ _ _ fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact766 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic42 _ _ _ fact82 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact767 : ¬(PrespectralSpace (sp63)) :=
  propLogic42 _ _ _ fact107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact768 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic55 _ _ _ Shared02.fact106 fact278 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact769 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic42 _ _ _ fact112 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact770 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic42 _ _ _ fact116 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact771 : ¬(Finite (sp63)) :=
  propLogic42 _ _ _ fact119 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact772 : ¬(Countable (sp63)) :=
  propLogic42 _ _ _ fact87 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact773 : FirstCountableTopology (sp63) :=
  propLogic55 _ _ _ Shared02.fact116 fact593 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact774 : ¬(SecondCountableTopology (sp63)) :=
  propLogic44 _ _ _ Shared02.fact119 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact775 : ¬(BaireSpace (sp63)) :=
  propLogic42 _ _ _ fact126 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact776 : T0Space (sp63) :=
  propLogic55 _ _ _ Shared02.fact120 fact69 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact777 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic41 _ _ fact753 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact778 : ¬(T1Space (sp45)) :=
  have h1762 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1762
  have _h1761 : Nonempty (sp63) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact779 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have h1766 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1766
  have _h1765 : Nonempty (sp63) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact780 : ¬(T2Space (sp45)) :=
  have h1770 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1770
  have _h1769 : Nonempty (sp63) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact781 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic41 _ _ fact757 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact782 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic41 _ _ fact758 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact783 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic41 _ _ fact759 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact784 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic41 _ _ fact760 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact785 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic41 _ _ fact761 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact786 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic41 _ _ fact762 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact787 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic41 _ _ fact763 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact788 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic38 _ _ fact764 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact789 : CompactSpace (sp45) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact790 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic41 _ _ fact766 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact791 : ¬(PrespectralSpace (sp45)) :=
  propLogic41 _ _ fact767 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact792 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic38 _ _ fact768 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact793 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic41 _ _ fact769 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact794 : ¬(ZeroDimensionalSpace (sp45)) :=
  have h1800 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h1800
  have _h1799 : Nonempty (sp63) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact795 : ¬(Finite (sp45)) :=
  propLogic41 _ _ fact771 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact796 : ¬(Countable (sp45)) :=
  propLogic41 _ _ fact772 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact797 : FirstCountableTopology (sp45) :=
  propLogic38 _ _ fact773 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact798 : ¬(SecondCountableTopology (sp45)) :=
  propLogic41 _ _ fact774 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact799 : ¬(BaireSpace (sp45)) :=
  propLogic41 _ _ fact775 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact800 : T0Space (sp45) :=
  propLogic38 _ _ fact776 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact801 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic57 _ _ _ fact623 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(T1Space (sp47)) :=
  propLogic57 _ _ _ fact625 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic57 _ _ _ fact627 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : ¬(T2Space (sp47)) :=
  propLogic57 _ _ _ fact629 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : TopologyByExample.DSpace (sp47) :=
  propLogic56 _ _ _ Shared03.fact108 fact632 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact806 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic57 _ _ _ fact634 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact807 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic57 _ _ _ fact636 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact808 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic58 _ _ _ Shared03.fact88 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact809 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic58 _ _ _ Shared03.fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact810 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic58 _ _ _ Shared03.fact91 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact811 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic58 _ _ _ Shared03.fact90 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact812 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic56 _ _ _ Shared03.fact107 fact647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact813 : CompactSpace (sp47) :=
  propLogic56 _ _ _ Shared03.fact92 fact650 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact814 : LocallyCompactSpace (sp47) :=
  propLogic56 _ _ _ Shared03.fact106 fact653 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact815 : ¬(PrespectralSpace (sp47)) :=
  propLogic58 _ _ _ Shared03.fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact816 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared00.fact33 Shared01.fact174 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact817 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact816 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact818 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic56 _ _ _ Shared03.fact98 fact817 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact819 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic58 _ _ _ Shared03.fact113 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact820 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic58 _ _ _ Shared03.fact104 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact821 : ¬(Finite (sp47)) :=
  propLogic58 _ _ _ Shared03.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact822 : ¬(Countable (sp47)) :=
  propLogic58 _ _ _ Shared03.fact86 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact823 : FirstCountableTopology (sp47) :=
  propLogic56 _ _ _ Shared03.fact111 fact668 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact824 : ¬(SecondCountableTopology (sp47)) :=
  propLogic58 _ _ _ Shared03.fact109 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact825 : ¬(BaireSpace (sp47)) :=
  propLogic57 _ _ _ fact672 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact826 : T0Space (sp47) :=
  propLogic56 _ _ _ Shared03.fact115 fact675 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact827 : TopologyByExample.TDSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact89 Shared00.fact44 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : T1Space (sp64) :=
  propLogic55 _ _ _ Shared03.fact82 Shared00.fact23 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic42 _ _ _ Shared00.fact43 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : ¬(T2Space (sp64)) :=
  propLogic42 _ _ _ Shared00.fact46 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : TopologyByExample.DSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact108 Shared00.fact24 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic42 _ _ _ Shared00.fact25 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic42 _ _ _ Shared00.fact26 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic42 _ _ _ Shared00.fact22 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic42 _ _ _ Shared00.fact45 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic42 _ _ _ Shared00.fact28 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic42 _ _ _ Shared00.fact27 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact107 Shared00.fact38 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : CompactSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact92 Shared00.fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : LocallyCompactSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact106 Shared00.fact37 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact841 : ¬(PrespectralSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact98 Shared00.fact34 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact113 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic42 _ _ _ Shared00.fact48 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact845 : ¬(Finite (sp64)) :=
  propLogic42 _ _ _ Shared00.fact40 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact846 : ¬(Countable (sp64)) :=
  propLogic44 _ _ _ Shared03.fact86 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact847 : FirstCountableTopology (sp64) :=
  propLogic55 _ _ _ Shared03.fact111 Shared00.fact42 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact848 : ¬(SecondCountableTopology (sp64)) :=
  propLogic44 _ _ _ Shared03.fact109 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact849 : ¬(BaireSpace (sp64)) :=
  propLogic42 _ _ _ Shared00.fact32 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact850 : T0Space (sp64) :=
  propLogic55 _ _ _ Shared03.fact115 Shared00.fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact851 : SecondCountableTopology (sp59) :=
  propLogic30 _ _ _ Shared01.fact286 fact86 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact852 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic41 _ _ fact63 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact853 : ¬(T1Space (sp42)) :=
  have h1920 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1920
  have h1921 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1921
  have _h1919 : Nonempty (sp59) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact854 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have h1925 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1925
  have h1926 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1926
  have _h1924 : Nonempty (sp59) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact855 : ¬(T2Space (sp42)) :=
  have h1930 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1930
  have h1931 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1931
  have _h1929 : Nonempty (sp59) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact856 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic41 _ _ fact77 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact857 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic41 _ _ fact79 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact858 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic41 _ _ fact84 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact859 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic41 _ _ fact89 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact860 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic41 _ _ fact92 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact861 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic41 _ _ fact96 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact862 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic41 _ _ fact98 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact863 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic38 _ _ fact100 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact864 : CompactSpace (sp42) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact865 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic41 _ _ fact105 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact866 : ¬(PrespectralSpace (sp42)) :=
  propLogic41 _ _ fact108 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact867 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic41 _ _ fact110 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact868 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic41 _ _ fact113 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact869 : ¬(ZeroDimensionalSpace (sp42)) :=
  have h1961 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1961
  have h1962 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1962
  have _h1960 : Nonempty (sp59) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact870 : ¬(Finite (sp42)) :=
  propLogic41 _ _ fact120 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact871 : ¬(Countable (sp42)) :=
  propLogic41 _ _ fact122 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact872 : FirstCountableTopology (sp42) :=
  propLogic38 _ _ fact594 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact873 : SecondCountableTopology (sp42) :=
  propLogic38 _ _ fact851 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact874 : ¬(BaireSpace (sp42)) :=
  propLogic41 _ _ fact127 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact875 : T0Space (sp42) :=
  propLogic38 _ _ fact129 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact876 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic41 _ _ fact62 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact877 : ¬(T1Space (sp60)) :=
  have _h1979 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact878 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1982 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact879 : ¬(T2Space (sp60)) :=
  have _h1985 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact880 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic41 _ _ fact65 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact881 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic41 _ _ fact70 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact882 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic41 _ _ fact83 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact883 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic41 _ _ fact88 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact884 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic41 _ _ fact91 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact885 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic41 _ _ fact95 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact886 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic41 _ _ fact94 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact887 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic38 _ _ fact81 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact888 : CompactSpace (sp60) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact889 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic41 _ _ fact82 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact890 : ¬(PrespectralSpace (sp60)) :=
  propLogic41 _ _ fact107 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact891 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic38 _ _ fact278 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact892 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic41 _ _ fact112 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact893 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2014 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact894 : ¬(Finite (sp60)) :=
  propLogic41 _ _ fact119 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact895 : ¬(Countable (sp60)) :=
  propLogic41 _ _ fact87 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact896 : FirstCountableTopology (sp60) :=
  propLogic38 _ _ fact593 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact897 : SecondCountableTopology (sp60) :=
  propLogic38 _ _ fact86 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact898 : ¬(BaireSpace (sp60)) :=
  propLogic41 _ _ fact126 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact899 : T0Space (sp60) :=
  propLogic38 _ _ fact69 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact900 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic41 _ _ fact32 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact901 : ¬(T1Space (sp19)) :=
  have h2032 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2032
  have _h2031 : Nonempty (sp43) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact902 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have h2036 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2036
  have _h2035 : Nonempty (sp43) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact903 : ¬(T2Space (sp19)) :=
  have h2040 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2040
  have _h2039 : Nonempty (sp43) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact904 : TopologyByExample.DSpace (sp19) :=
  propLogic38 _ _ fact37 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact905 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic41 _ _ fact38 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact906 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic41 _ _ fact39 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact907 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic63 _ _ fact40 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact908 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic99 _ _ _ fact43 fact37 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact909 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic41 _ _ fact44 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact910 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic41 _ _ fact45 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact911 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic41 _ _ fact46 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact912 : ¬(CompactSpace (sp19)) :=
  propLogic41 _ _ fact47 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact913 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic41 _ _ fact48 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact914 : ¬(PrespectralSpace (sp19)) :=
  propLogic41 _ _ fact49 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact915 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic41 _ _ fact51 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact916 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic41 _ _ fact52 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact917 : ¬(ZeroDimensionalSpace (sp19)) :=
  have h2070 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2070
  have _h2069 : Nonempty (sp43) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact918 : ¬(Finite (sp19)) :=
  propLogic41 _ _ fact54 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact919 : ¬(Countable (sp19)) :=
  propLogic41 _ _ fact56 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact920 : ¬(FirstCountableTopology (sp19)) :=
  propLogic41 _ _ fact57 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact921 : ¬(SecondCountableTopology (sp19)) :=
  propLogic41 _ _ fact58 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact922 : BaireSpace (sp19) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact923 : T0Space (sp19) :=
  propLogic38 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact924 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic41 _ _ fact64 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact925 : ¬(T1Space (sp10)) :=
  have h2088 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2088
  have _h2087 : Nonempty (sp32) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact926 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have h2092 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2092
  have _h2091 : Nonempty (sp32) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact927 : ¬(T2Space (sp10)) :=
  have h2096 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2096
  have _h2095 : Nonempty (sp32) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact928 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic41 _ _ fact78 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact929 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic41 _ _ fact80 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact930 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic41 _ _ fact85 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact931 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic63 _ _ fact90 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact932 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic64 _ _ _ fact93 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact933 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic41 _ _ fact97 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact934 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic41 _ _ fact99 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact935 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic38 _ _ fact101 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact936 : ¬(CompactSpace (sp10)) :=
  propLogic41 _ _ fact104 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact937 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic41 _ _ fact106 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact938 : ¬(PrespectralSpace (sp10)) :=
  propLogic41 _ _ fact109 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact939 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic41 _ _ fact111 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact940 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic41 _ _ fact114 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact941 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h2126 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2126
  have _h2125 : Nonempty (sp32) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact942 : ¬(Finite (sp10)) :=
  propLogic41 _ _ fact121 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact943 : ¬(Countable (sp10)) :=
  propLogic41 _ _ fact123 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact944 : ¬(FirstCountableTopology (sp10)) :=
  propLogic41 _ _ fact124 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact945 : ¬(SecondCountableTopology (sp10)) :=
  propLogic41 _ _ fact125 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact946 : BaireSpace (sp10) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact947 : T0Space (sp10) :=
  propLogic38 _ _ fact130 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact948 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2143 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2144 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic42 _ _ _ Shared00.fact169 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact949 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact948 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact950 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic67 _ _ fact949 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact951 : ¬(T1Space (sp17)) :=
  propLogic2 _ _ fact950 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp17)))
private theorem fact952 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2154 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2155 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic45 _ _ _ _ _ Shared01.fact277 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact953 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact952 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact954 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic67 _ _ fact953 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact955 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic2 _ _ fact954 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp17)))
private theorem fact956 : TopologyByExample.PathPreconnectedSpace (sp17) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact957 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  have h2166 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2166
  have h2167 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2167
  have _h2165 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact958 : ¬(TopologyByExample.ArcConnectedSpace (sp17)) :=
  propLogic46 _ _ fact957 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact959 : ¬(T2Space (sp17)) :=
  propLogic18 _ _ _ fact956 fact958 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp17)))
private theorem fact960 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic30 _ _ _ Shared01.fact285 Shared00.fact162 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact961 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic38 _ _ fact960 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact962 : TopologyByExample.DSpace (sp17) :=
  propLogic68 _ _ fact961 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact963 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2180 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2181 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic40 _ _ _ _ _ Shared00.fact164 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact964 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact963 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact965 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic67 _ _ fact964 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact966 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2188 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2189 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic42 _ _ _ Shared00.fact168 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact967 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact966 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact968 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic67 _ _ fact967 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact969 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2196 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2197 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic42 _ _ _ Shared00.fact151 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact970 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact969 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact971 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic46 _ _ fact970 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact972 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2204 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2205 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic71 _ _ _ _ _ Shared01.fact290 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact972 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact974 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic69 _ _ _ fact973 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact975 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2212 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2213 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic42 _ _ _ Shared00.fact155 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact976 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact975 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact977 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic67 _ _ fact976 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact978 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2220 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2221 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic42 _ _ _ Shared00.fact154 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact979 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact978 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact980 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic67 _ _ fact979 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact981 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2228 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2229 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic42 _ _ _ Shared00.fact159 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact982 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact981 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact983 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic67 _ _ fact982 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact984 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact985 : CompactSpace (sp17) :=
  propLogic68 _ _ fact984 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact986 : ¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2240 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2241 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic48 _ _ _ Shared00.fact160 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact987 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact986 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact988 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic67 _ _ fact987 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact989 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2248 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2249 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic42 _ _ _ Shared00.fact161 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact990 : ¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact989 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact991 : ¬(PrespectralSpace (sp17)) :=
  propLogic67 _ _ fact990 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact992 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2256 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2257 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic42 _ _ _ Shared00.fact166 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact993 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact992 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact994 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic67 _ _ fact993 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact995 : LocallyPathConnectedSpace (sp17) :=
  propLogic43 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact996 : LocallyConnectedSpace (sp17) :=
  propLogic4 _ _ fact995 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp17)))
private theorem fact997 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic43 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact998 : CountablyCompactSpace (sp17) :=
  propLogic68 _ _ fact997 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact999 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2274 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic46 _ _ Shared00.fact150 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1000 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact999 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1001 : ¬(FirstCountableTopology (sp17)) :=
  propLogic67 _ _ fact1000 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1002 : ¬(PerfectlyNormalSpace (sp17)) :=
  propLogic21 _ _ _ fact998 fact1001 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp17)))
private theorem fact1003 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic21 _ _ _ fact996 fact1002 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp17)))
private theorem fact1004 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2283 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2284 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic42 _ _ _ Shared00.fact163 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1005 : ¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact1004 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1006 : ¬(Finite (sp17)) :=
  propLogic67 _ _ fact1005 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1007 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2291 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2292 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact284 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1008 : ¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact1007 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1009 : ¬(Countable (sp17)) :=
  propLogic67 _ _ fact1008 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1010 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h2299 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic46 _ _ Shared00.fact153 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1011 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic41 _ _ fact1010 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1012 : ¬(SecondCountableTopology (sp17)) :=
  propLogic67 _ _ fact1011 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1013 : BaireSpace (sp17) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1014 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic30 _ _ _ Shared01.fact292 Shared00.fact170 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1015 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic38 _ _ fact1014 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1016 : T0Space (sp17) :=
  propLogic68 _ _ fact1015 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))
private theorem fact1017 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic67 _ _ fact155 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact1018 : ¬(T1Space (sp4)) :=
  propLogic2 _ _ fact1017 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1019 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic67 _ _ fact170 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact1020 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic2 _ _ fact1019 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1021 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp22)))
private theorem fact1022 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp22)) :=
  have h2325 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2325
  have _h2324 : Nonempty (sp43) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp43)))
private theorem fact1023 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic46 _ _ fact1022 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp22)))
private theorem fact1024 : ¬(T2Space (sp4)) :=
  propLogic18 _ _ _ fact1021 fact1023 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1025 : TopologyByExample.DSpace (sp4) :=
  propLogic68 _ _ fact159 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact1026 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic67 _ _ fact160 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact1027 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic67 _ _ fact161 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact1028 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic46 _ _ fact162 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact1029 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic100 _ _ _ fact163 fact159 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact1030 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic67 _ _ fact164 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact1031 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic67 _ _ fact165 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact1032 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic67 _ _ fact166 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact1033 : CompactSpace (sp4) :=
  propLogic68 _ _ fact167 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact1034 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic67 _ _ fact168 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact1035 : ¬(PrespectralSpace (sp4)) :=
  propLogic67 _ _ fact169 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact1036 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic67 _ _ fact171 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact1037 : LocallyPathConnectedSpace (sp4) :=
  propLogic43 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp22)))
private theorem fact1038 : LocallyConnectedSpace (sp4) :=
  propLogic4 _ _ fact1037 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp4)))
private theorem fact1039 : CountablyCompactSpace (sp22) :=
  propLogic43 _ («conditional_rule.open-extension-countably-compact» (X := (sp43)))
private theorem fact1040 : CountablyCompactSpace (sp4) :=
  propLogic68 _ _ fact1039 («conditional_rule.closed-extension-countably-compact» (X := (sp22)))
private theorem fact1041 : ¬(FirstCountableTopology (sp4)) :=
  propLogic67 _ _ fact175 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact1042 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic21 _ _ _ fact1040 fact1041 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp4)))
private theorem fact1043 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic21 _ _ _ fact1038 fact1042 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp4)))
private theorem fact1044 : ¬(Finite (sp4)) :=
  propLogic67 _ _ fact173 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact1045 : ¬(Countable (sp4)) :=
  propLogic67 _ _ fact174 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact1046 : ¬(SecondCountableTopology (sp4)) :=
  propLogic67 _ _ fact176 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact1047 : BaireSpace (sp4) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact1048 : T0Space (sp4) :=
  propLogic68 _ _ fact178 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact1049 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic67 _ _ fact179 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1050 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic67 _ _ fact183 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1051 : ¬(T1Space (sp1)) :=
  propLogic2 _ _ fact1050 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1052 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic67 _ _ fact194 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1053 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic2 _ _ fact1052 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1054 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1055 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have h2393 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2393
  have _h2392 : Nonempty (sp32) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp32)))
private theorem fact1056 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic46 _ _ fact1055 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1057 : ¬(T2Space (sp1)) :=
  propLogic18 _ _ _ fact1054 fact1056 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1058 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic67 _ _ fact184 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1059 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic67 _ _ fact185 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1060 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic46 _ _ fact186 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1061 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic69 _ _ _ fact187 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1062 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic67 _ _ fact188 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1063 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic67 _ _ fact189 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1064 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic68 _ _ fact190 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1065 : CompactSpace (sp1) :=
  propLogic68 _ _ fact191 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1066 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic67 _ _ fact192 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1067 : ¬(PrespectralSpace (sp1)) :=
  propLogic67 _ _ fact193 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1068 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic67 _ _ fact195 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1069 : LocallyPathConnectedSpace (sp1) :=
  propLogic43 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact1070 : LocallyConnectedSpace (sp1) :=
  propLogic4 _ _ fact1069 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1071 : CountablyCompactSpace (sp14) :=
  propLogic43 _ («conditional_rule.open-extension-countably-compact» (X := (sp32)))
private theorem fact1072 : CountablyCompactSpace (sp1) :=
  propLogic68 _ _ fact1071 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact1073 : ¬(FirstCountableTopology (sp1)) :=
  propLogic67 _ _ fact199 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1074 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic21 _ _ _ fact1072 fact1073 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1075 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic21 _ _ _ fact1070 fact1074 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1076 : ¬(Finite (sp1)) :=
  propLogic67 _ _ fact197 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1077 : ¬(Countable (sp1)) :=
  propLogic67 _ _ fact198 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1078 : ¬(SecondCountableTopology (sp1)) :=
  propLogic67 _ _ fact200 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1079 : BaireSpace (sp1) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1080 : T0Space (sp1) :=
  propLogic68 _ _ fact202 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1081 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic41 _ _ fact227 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1082 : ¬(T1Space (sp13)) :=
  have h2448 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2448
  have h2447 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2447
  have _h2446 : Nonempty (sp36) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1083 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h2453 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2453
  have h2452 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2452
  have _h2451 : Nonempty (sp36) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1084 : ¬(T2Space (sp13)) :=
  have h2458 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2458
  have h2457 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2457
  have _h2456 : Nonempty (sp36) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1085 : TopologyByExample.DSpace (sp13) :=
  propLogic38 _ _ fact235 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1086 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic41 _ _ fact236 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1087 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic41 _ _ fact237 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1088 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic63 _ _ fact238 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1089 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic99 _ _ _ fact240 fact235 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1090 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic41 _ _ fact241 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1091 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic41 _ _ fact242 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1092 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic41 _ _ fact243 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1093 : ¬(CompactSpace (sp13)) :=
  propLogic41 _ _ fact244 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1094 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic41 _ _ fact245 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1095 : ¬(PrespectralSpace (sp13)) :=
  propLogic41 _ _ fact246 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1096 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic38 _ _ fact248 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1097 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic41 _ _ fact250 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1098 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h2489 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2489
  have h2488 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2488
  have _h2487 : Nonempty (sp36) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1099 : ¬(Finite (sp13)) :=
  propLogic41 _ _ fact254 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1100 : ¬(Countable (sp13)) :=
  propLogic41 _ _ fact256 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1101 : ¬(FirstCountableTopology (sp13)) :=
  propLogic41 _ _ fact257 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1102 : ¬(SecondCountableTopology (sp13)) :=
  propLogic41 _ _ fact259 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1103 : BaireSpace (sp13) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1104 : T0Space (sp13) :=
  propLogic38 _ _ fact262 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1105 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic41 _ _ fact263 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1106 : ¬(T1Space (sp30)) :=
  have h2507 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2507
  have _h2506 : Nonempty (sp55) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1107 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h2511 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2511
  have _h2510 : Nonempty (sp55) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1108 : ¬(T2Space (sp30)) :=
  have h2515 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2515
  have _h2514 : Nonempty (sp55) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1109 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic41 _ _ fact267 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1110 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic41 _ _ fact268 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1111 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic41 _ _ fact269 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1112 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic63 _ _ fact270 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1113 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic64 _ _ _ fact271 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1114 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic41 _ _ fact272 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1115 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic41 _ _ fact273 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1116 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic38 _ _ fact274 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1117 : ¬(CompactSpace (sp30)) :=
  propLogic41 _ _ fact275 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1118 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic41 _ _ fact276 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1119 : ¬(PrespectralSpace (sp30)) :=
  propLogic41 _ _ fact277 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1120 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic38 _ _ fact279 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1121 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic41 _ _ fact280 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1122 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h2545 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2545
  have _h2544 : Nonempty (sp55) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1123 : ¬(Finite (sp30)) :=
  propLogic41 _ _ fact282 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1124 : ¬(Countable (sp30)) :=
  propLogic41 _ _ fact283 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1125 : ¬(FirstCountableTopology (sp30)) :=
  propLogic41 _ _ fact284 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1126 : ¬(SecondCountableTopology (sp30)) :=
  propLogic41 _ _ fact285 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1127 : BaireSpace (sp30) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1128 : T0Space (sp30) :=
  propLogic38 _ _ fact287 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1129 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic67 _ _ fact312 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1130 : ¬(T1Space (sp3)) :=
  propLogic2 _ _ fact1129 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1131 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic67 _ _ fact317 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1132 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic6 _ _ fact1131 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1133 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1134 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have h2574 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2574
  have h2573 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2573
  have _h2572 : Nonempty (sp36) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp36)))
private theorem fact1135 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic46 _ _ fact1134 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1136 : ¬(T2Space (sp3)) :=
  propLogic18 _ _ _ fact1133 fact1135 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1137 : TopologyByExample.DSpace (sp3) :=
  propLogic68 _ _ fact316 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1138 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic67 _ _ fact318 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic46 _ _ fact319 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1140 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic100 _ _ _ fact320 fact316 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic67 _ _ fact321 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1142 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic67 _ _ fact322 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1143 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic67 _ _ fact323 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1144 : CompactSpace (sp3) :=
  propLogic68 _ _ fact324 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1145 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic67 _ _ fact325 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1146 : ¬(PrespectralSpace (sp3)) :=
  propLogic67 _ _ fact326 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1147 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic68 _ _ fact327 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1148 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic67 _ _ fact328 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1149 : LocallyPathConnectedSpace (sp3) :=
  propLogic43 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp18)))
private theorem fact1150 : LocallyConnectedSpace (sp3) :=
  propLogic4 _ _ fact1149 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact1151 : CountablyCompactSpace (sp18) :=
  propLogic43 _ («conditional_rule.open-extension-countably-compact» (X := (sp36)))
private theorem fact1152 : CountablyCompactSpace (sp3) :=
  propLogic68 _ _ fact1151 («conditional_rule.closed-extension-countably-compact» (X := (sp18)))
private theorem fact1153 : ¬(FirstCountableTopology (sp3)) :=
  propLogic67 _ _ fact332 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1154 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic21 _ _ _ fact1152 fact1153 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1155 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic21 _ _ _ fact1150 fact1154 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1156 : ¬(Finite (sp3)) :=
  propLogic67 _ _ fact330 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1157 : ¬(Countable (sp3)) :=
  propLogic67 _ _ fact331 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1158 : ¬(SecondCountableTopology (sp3)) :=
  propLogic67 _ _ fact333 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1159 : BaireSpace (sp3) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1160 : T0Space (sp3) :=
  propLogic68 _ _ fact335 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1161 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic67 _ _ fact336 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1162 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic67 _ _ fact340 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1163 : ¬(T1Space (sp12)) :=
  propLogic2 _ _ fact1162 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1164 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic67 _ _ fact341 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1165 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic6 _ _ fact1164 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp12)))
private theorem fact1166 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1167 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have h2642 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h2642
  have _h2641 : Nonempty (sp55) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp55)))
private theorem fact1168 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic46 _ _ fact1167 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1169 : ¬(T2Space (sp12)) :=
  propLogic18 _ _ _ fact1166 fact1168 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1170 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic67 _ _ fact342 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1171 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic46 _ _ fact343 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1172 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic69 _ _ _ fact344 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1173 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic67 _ _ fact345 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1174 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic67 _ _ fact346 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1175 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic68 _ _ fact347 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1176 : CompactSpace (sp12) :=
  propLogic68 _ _ fact348 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1177 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic67 _ _ fact349 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1178 : ¬(PrespectralSpace (sp12)) :=
  propLogic67 _ _ fact350 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1179 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic68 _ _ fact351 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1180 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic67 _ _ fact352 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1181 : LocallyPathConnectedSpace (sp12) :=
  propLogic43 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1182 : LocallyConnectedSpace (sp12) :=
  propLogic4 _ _ fact1181 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1183 : CountablyCompactSpace (sp35) :=
  propLogic43 _ («conditional_rule.open-extension-countably-compact» (X := (sp55)))
private theorem fact1184 : CountablyCompactSpace (sp12) :=
  propLogic68 _ _ fact1183 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1185 : ¬(FirstCountableTopology (sp12)) :=
  propLogic67 _ _ fact356 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1186 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic21 _ _ _ fact1184 fact1185 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1187 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic21 _ _ _ fact1182 fact1186 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1188 : ¬(Finite (sp12)) :=
  propLogic67 _ _ fact354 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1189 : ¬(Countable (sp12)) :=
  propLogic67 _ _ fact355 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1190 : ¬(SecondCountableTopology (sp12)) :=
  propLogic67 _ _ fact357 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1191 : BaireSpace (sp12) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1192 : T0Space (sp12) :=
  propLogic68 _ _ fact359 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1193 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic67 _ _ Shared00.fact169 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1194 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic42 _ _ _ fact1193 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1195 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic57 _ _ _ fact1194 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1196 : ¬(T1Space (sp6)) :=
  propLogic58 _ _ _ Shared03.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1197 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic58 _ _ _ Shared03.fact242 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1198 : ¬(T2Space (sp6)) :=
  propLogic58 _ _ _ Shared03.fact253 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1199 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic44 _ _ _ Shared02.fact169 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1200 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic57 _ _ _ fact1199 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1201 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic67 _ _ Shared00.fact164 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1202 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic42 _ _ _ fact1201 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1203 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic57 _ _ _ fact1202 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1204 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic67 _ _ Shared00.fact168 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1205 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic42 _ _ _ fact1204 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1206 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic57 _ _ _ fact1205 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1207 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic46 _ _ Shared00.fact151 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1208 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic42 _ _ _ fact1207 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1209 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic57 _ _ _ fact1208 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1210 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic100 _ _ _ Shared00.fact167 Shared00.fact162 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1211 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic55 _ _ _ Shared02.fact173 fact1210 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1212 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic56 _ _ _ Shared03.fact247 fact1211 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1213 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic67 _ _ Shared00.fact155 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1214 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic42 _ _ _ fact1213 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1215 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic57 _ _ _ fact1214 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1216 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic67 _ _ Shared00.fact154 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1217 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic42 _ _ _ fact1216 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1218 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic57 _ _ _ fact1217 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1219 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic67 _ _ Shared00.fact159 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1220 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic42 _ _ _ fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1221 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic57 _ _ _ fact1220 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1222 : ¬(CompactSpace (sp57)) :=
  propLogic67 _ _ Shared00.fact158 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1223 : ¬(CompactSpace (sp25)) :=
  propLogic42 _ _ _ fact1222 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1224 : ¬(CompactSpace (sp6)) :=
  propLogic57 _ _ _ fact1223 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1225 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic67 _ _ Shared00.fact160 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1226 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic42 _ _ _ fact1225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1227 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic57 _ _ _ fact1226 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1228 : ¬(PrespectralSpace (sp57)) :=
  propLogic67 _ _ Shared00.fact161 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1229 : ¬(PrespectralSpace (sp25)) :=
  propLogic42 _ _ _ fact1228 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1230 : ¬(PrespectralSpace (sp6)) :=
  propLogic57 _ _ _ fact1229 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1231 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic58 _ _ _ Shared03.fact231 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1232 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic58 _ _ _ Shared03.fact244 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1233 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic58 _ _ _ Shared03.fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1234 : ¬(Finite (sp6)) :=
  propLogic58 _ _ _ Shared03.fact239 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1235 : Countable (sp57) :=
  propLogic68 _ _ Shared00.fact152 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1236 : Countable (sp25) :=
  propLogic55 _ _ _ Shared02.fact168 fact1235 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1237 : Countable (sp6) :=
  propLogic56 _ _ _ Shared03.fact237 fact1236 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1238 : ¬(FirstCountableTopology (sp57)) :=
  propLogic67 _ _ Shared00.fact150 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1239 : ¬(FirstCountableTopology (sp25)) :=
  propLogic42 _ _ _ fact1238 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1240 : ¬(FirstCountableTopology (sp6)) :=
  propLogic57 _ _ _ fact1239 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1241 : ¬(SecondCountableTopology (sp57)) :=
  propLogic67 _ _ Shared00.fact153 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1242 : ¬(SecondCountableTopology (sp25)) :=
  propLogic42 _ _ _ fact1241 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1243 : ¬(SecondCountableTopology (sp6)) :=
  propLogic57 _ _ _ fact1242 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1244 : BaireSpace (sp57) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1245 : BaireSpace (sp25) :=
  propLogic55 _ _ _ Shared02.fact160 fact1244 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1246 : BaireSpace (sp6) :=
  propLogic56 _ _ _ Shared03.fact229 fact1245 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1247 : T0Space (sp57) :=
  propLogic68 _ _ Shared00.fact170 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1248 : T0Space (sp25) :=
  propLogic55 _ _ _ Shared02.fact175 fact1247 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1249 : T0Space (sp6) :=
  propLogic56 _ _ _ Shared03.fact250 fact1248 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1250 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic41 _ _ fact389 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1251 : ¬(T1Space (sp29)) :=
  have h2810 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2810
  have _h2809 : Nonempty (sp54) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1252 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have h2814 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2814
  have _h2813 : Nonempty (sp54) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1253 : ¬(T2Space (sp29)) :=
  have h2818 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2818
  have _h2817 : Nonempty (sp54) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1254 : TopologyByExample.DSpace (sp29) :=
  propLogic38 _ _ fact393 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1255 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic41 _ _ fact394 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1256 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic41 _ _ fact395 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1257 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic63 _ _ fact396 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1258 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic99 _ _ _ fact8 fact393 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1259 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic41 _ _ fact397 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1260 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic41 _ _ fact11 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1261 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic41 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1262 : ¬(CompactSpace (sp29)) :=
  propLogic41 _ _ fact398 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1263 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic41 _ _ fact16 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1264 : ¬(PrespectralSpace (sp29)) :=
  propLogic41 _ _ fact399 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1265 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic41 _ _ fact19 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1266 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic41 _ _ fact400 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1267 : ¬(ZeroDimensionalSpace (sp29)) :=
  have h2848 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2848
  have _h2847 : Nonempty (sp54) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1268 : ¬(Finite (sp29)) :=
  propLogic41 _ _ fact402 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1269 : Countable (sp29) :=
  propLogic38 _ _ fact403 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1270 : ¬(FirstCountableTopology (sp29)) :=
  propLogic41 _ _ fact25 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1271 : ¬(SecondCountableTopology (sp29)) :=
  propLogic41 _ _ fact27 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1272 : BaireSpace (sp29) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1273 : T0Space (sp29) :=
  propLogic38 _ _ fact30 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1274 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic41 _ _ fact1195 («conditional_rule.open-extension-t-d» (X := (sp6)))
private theorem fact1275 : ¬(T1Space (sp0)) :=
  have h2866 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2866
  have _h2865 : Nonempty (sp6) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp6)))
private theorem fact1276 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have h2870 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2870
  have _h2869 : Nonempty (sp6) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp6)))
private theorem fact1277 : ¬(T2Space (sp0)) :=
  have h2874 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2874
  have _h2873 : Nonempty (sp6) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp6)))
private theorem fact1278 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic41 _ _ fact1200 («conditional_rule.open-extension-d-space» (X := (sp6)))
private theorem fact1279 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic41 _ _ fact1203 («conditional_rule.open-extension-well-filtered» (X := (sp6)))
private theorem fact1280 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic41 _ _ fact1206 («conditional_rule.open-extension-sober» (X := (sp6)))
private theorem fact1281 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic41 _ _ fact1209 («conditional_rule.open-extension-alexandrov» (X := (sp6)))
private theorem fact1282 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic38 _ _ fact1212 («conditional_rule.open-extension-scott» (X := (sp6)))
private theorem fact1283 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic41 _ _ fact1215 («conditional_rule.open-extension-b-space» (X := (sp6)))
private theorem fact1284 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic41 _ _ fact1218 («conditional_rule.open-extension-c-space» (X := (sp6)))
private theorem fact1285 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic41 _ _ fact1221 («conditional_rule.open-extension-core-compact» (X := (sp6)))
private theorem fact1286 : CompactSpace (sp0) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp6)))
private theorem fact1287 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic41 _ _ fact1227 («conditional_rule.open-extension-locally-compact» (X := (sp6)))
private theorem fact1288 : ¬(PrespectralSpace (sp0)) :=
  propLogic41 _ _ fact1230 («conditional_rule.open-extension-compact-open-basis» (X := (sp6)))
private theorem fact1289 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic41 _ _ fact1231 («conditional_rule.open-extension-coherent» (X := (sp6)))
private theorem fact1290 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic41 _ _ fact1232 («conditional_rule.open-extension-noetherian» (X := (sp6)))
private theorem fact1291 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h2904 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2904
  have _h2903 : Nonempty (sp6) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1292 : ¬(Finite (sp0)) :=
  propLogic41 _ _ fact1234 («conditional_rule.open-extension-finite» (X := (sp6)))
private theorem fact1293 : Countable (sp0) :=
  propLogic38 _ _ fact1237 («conditional_rule.open-extension-countable» (X := (sp6)))
private theorem fact1294 : ¬(FirstCountableTopology (sp0)) :=
  propLogic41 _ _ fact1240 («conditional_rule.open-extension-first-countable» (X := (sp6)))
private theorem fact1295 : ¬(SecondCountableTopology (sp0)) :=
  propLogic41 _ _ fact1243 («conditional_rule.open-extension-second-countable» (X := (sp6)))
private theorem fact1296 : BaireSpace (sp0) :=
  propLogic38 _ _ fact1246 («conditional_rule.open-extension-baire» (X := (sp6)))
private theorem fact1297 : T0Space (sp0) :=
  propLogic38 _ _ fact1249 («conditional_rule.open-extension-t0» (X := (sp6)))
private theorem fact1298 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic67 _ _ fact429 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1299 : ¬(T1Space (sp11)) :=
  propLogic2 _ _ fact1298 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1300 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic67 _ _ fact444 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1301 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic2 _ _ fact1300 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1302 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp34)))
private theorem fact1303 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp34)) :=
  have h2932 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h2932
  have _h2931 : Nonempty (sp54) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp54)))
private theorem fact1304 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic46 _ _ fact1303 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp34)))
private theorem fact1305 : ¬(T2Space (sp11)) :=
  propLogic18 _ _ _ fact1302 fact1304 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1306 : TopologyByExample.DSpace (sp11) :=
  propLogic68 _ _ fact433 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1307 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic67 _ _ fact434 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1308 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic67 _ _ fact435 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1309 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic46 _ _ fact436 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1310 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic100 _ _ _ fact437 fact433 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1311 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic67 _ _ fact438 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1312 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic67 _ _ fact439 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1313 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic67 _ _ fact440 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1314 : CompactSpace (sp11) :=
  propLogic68 _ _ fact441 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1315 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic67 _ _ fact442 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1316 : ¬(PrespectralSpace (sp11)) :=
  propLogic67 _ _ fact443 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1317 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic67 _ _ fact445 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1318 : LocallyPathConnectedSpace (sp11) :=
  propLogic43 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp34)))
private theorem fact1319 : LocallyConnectedSpace (sp11) :=
  propLogic4 _ _ fact1318 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1320 : CountablyCompactSpace (sp34) :=
  propLogic43 _ («conditional_rule.open-extension-countably-compact» (X := (sp54)))
private theorem fact1321 : CountablyCompactSpace (sp11) :=
  propLogic68 _ _ fact1320 («conditional_rule.closed-extension-countably-compact» (X := (sp34)))
private theorem fact1322 : ¬(FirstCountableTopology (sp11)) :=
  propLogic67 _ _ fact449 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1323 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic21 _ _ _ fact1321 fact1322 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1324 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic21 _ _ _ fact1319 fact1323 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1325 : ¬(Finite (sp11)) :=
  propLogic67 _ _ fact447 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1326 : Countable (sp11) :=
  propLogic68 _ _ fact448 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1327 : ¬(SecondCountableTopology (sp11)) :=
  propLogic67 _ _ fact450 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1328 : BaireSpace (sp11) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1329 : T0Space (sp11) :=
  propLogic68 _ _ fact452 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1330 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic41 _ _ fact453 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1331 : ¬(T1Space (sp50)) :=
  have h2988 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2988
  have _h2987 : Nonempty (sp65) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1332 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have h2992 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2992
  have _h2991 : Nonempty (sp65) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1333 : ¬(T2Space (sp50)) :=
  have h2996 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2996
  have _h2995 : Nonempty (sp65) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1334 : TopologyByExample.DSpace (sp50) :=
  propLogic38 _ _ fact457 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1335 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic41 _ _ fact458 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1336 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic41 _ _ fact459 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1337 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic63 _ _ fact460 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1338 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic64 _ _ _ fact461 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1339 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic41 _ _ fact462 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1340 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic41 _ _ fact463 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1341 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic41 _ _ fact464 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1342 : ¬(CompactSpace (sp50)) :=
  propLogic41 _ _ fact465 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1343 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic41 _ _ fact466 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1344 : ¬(PrespectralSpace (sp50)) :=
  propLogic41 _ _ fact467 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1345 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic38 _ _ fact468 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1346 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic41 _ _ fact469 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp50)) :=
  have h3026 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h3026
  have _h3025 : Nonempty (sp65) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1348 : ¬(Finite (sp50)) :=
  propLogic41 _ _ fact471 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1349 : Countable (sp50) :=
  propLogic38 _ _ fact472 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1350 : ¬(FirstCountableTopology (sp50)) :=
  propLogic41 _ _ fact473 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1351 : ¬(SecondCountableTopology (sp50)) :=
  propLogic41 _ _ fact474 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1352 : BaireSpace (sp50) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1353 : T0Space (sp50) :=
  propLogic38 _ _ fact476 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1354 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1355 : T2Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1354 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1356 : T1Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1355 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1357 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1356 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1358 : TopologyByExample.TDSpace (sp62) :=
  propLogic59 _ _ _ Shared01.fact40 fact1357 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1359 : T1Space (sp62) :=
  propLogic59 _ _ _ Shared01.fact36 fact1356 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1360 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1355 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1361 : TopologyByExample.KCSpace (sp62) :=
  propLogic59 _ _ _ Shared01.fact26 fact1360 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1362 : T2Space (sp62) :=
  propLogic59 _ _ _ Shared01.fact25 fact1355 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1363 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1356 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1364 : TopologyByExample.DSpace (sp62) :=
  propLogic59 _ _ _ Shared01.fact37 fact1363 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1365 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1360 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1366 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic59 _ _ _ Shared01.fact42 fact1365 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1367 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1355 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1368 : TopologyByExample.SoberSpace (sp62) :=
  propLogic59 _ _ _ Shared01.fact34 fact1367 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1369 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic50 _ _ _ Shared01.fact15 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1370 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic50 _ _ _ Shared01.fact41 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1371 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic50 _ _ _ Shared01.fact19 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1372 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic50 _ _ _ Shared01.fact18 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1373 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic50 _ _ _ Shared01.fact35 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1374 : ¬(CompactSpace (sp62)) :=
  propLogic50 _ _ _ Shared01.fact31 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1375 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic50 _ _ _ Shared01.fact32 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1376 : ¬(PrespectralSpace (sp62)) :=
  propLogic50 _ _ _ Shared01.fact33 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1377 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1360 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1378 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic59 _ _ _ Shared01.fact27 fact1377 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1379 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic50 _ _ _ Shared01.fact39 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1380 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1381 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact1380 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1382 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact1381 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1383 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1382 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1384 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic52 _ _ _ fact1383 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1385 : ¬(Finite (sp62)) :=
  propLogic50 _ _ _ Shared01.fact38 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1386 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1387 : HereditarilyLindelofSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1386 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1388 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1389 : Countable TopologyByExample.IrregularLattice :=
  propLogic1 _ _ _ fact1387 fact1388 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1390 : Countable (sp62) :=
  propLogic59 _ _ _ Shared01.fact16 fact1389 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1391 : ¬(FirstCountableTopology (sp62)) :=
  propLogic50 _ _ _ Shared01.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1392 : ¬(SecondCountableTopology (sp62)) :=
  propLogic50 _ _ _ Shared01.fact17 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1393 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1388 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1394 : BaireSpace (sp62) :=
  propLogic59 _ _ _ Shared01.fact21 fact1393 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1395 : T0Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1388 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1396 : T0Space (sp62) :=
  propLogic59 _ _ _ Shared01.fact23 fact1395 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1397 : ¬(T1Space (sp57)) :=
  have _h3120 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1398 : ¬(T1Space (sp25)) :=
  propLogic42 _ _ _ fact1397 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1399 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h3125 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1400 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic42 _ _ _ fact1399 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1401 : ¬(T2Space (sp57)) :=
  have _h3130 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1402 : ¬(T2Space (sp25)) :=
  propLogic42 _ _ _ fact1401 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1403 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic68 _ _ Shared00.fact157 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1404 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic55 _ _ _ Shared02.fact163 fact1403 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1405 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic67 _ _ Shared00.fact166 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1406 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic42 _ _ _ fact1405 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1407 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h3143 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic42 _ _ _ fact1407 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1409 : ¬(Finite (sp57)) :=
  propLogic67 _ _ Shared00.fact163 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1410 : ¬(Finite (sp25)) :=
  propLogic42 _ _ _ fact1409 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1411 : TopologyByExample.DSpace (sp57) :=
  propLogic68 _ _ Shared00.fact162 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1412 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic67 _ _ fact501 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1413 : ¬(T1Space (sp26)) :=
  propLogic2 _ _ fact1412 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp26)))
private theorem fact1414 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic67 _ _ fact506 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1415 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic6 _ _ fact1414 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp26)))
private theorem fact1416 : TopologyByExample.PathPreconnectedSpace (sp26) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp51)))
private theorem fact1417 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp51)) :=
  have h3166 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h3166
  have _h3165 : Nonempty (sp65) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1418 : ¬(TopologyByExample.ArcConnectedSpace (sp26)) :=
  propLogic46 _ _ fact1417 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp51)))
private theorem fact1419 : ¬(T2Space (sp26)) :=
  propLogic18 _ _ _ fact1416 fact1418 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp26)))
private theorem fact1420 : TopologyByExample.DSpace (sp26) :=
  propLogic68 _ _ fact505 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1421 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic67 _ _ fact507 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic46 _ _ fact508 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1423 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic69 _ _ _ fact509 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1424 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic67 _ _ fact510 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1425 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic67 _ _ fact511 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1426 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic67 _ _ fact512 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1427 : CompactSpace (sp26) :=
  propLogic68 _ _ fact513 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1428 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic67 _ _ fact514 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1429 : ¬(PrespectralSpace (sp26)) :=
  propLogic67 _ _ fact515 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1430 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic68 _ _ fact516 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1431 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic67 _ _ fact517 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1432 : LocallyPathConnectedSpace (sp26) :=
  propLogic43 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp51)))
private theorem fact1433 : LocallyConnectedSpace (sp26) :=
  propLogic4 _ _ fact1432 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp26)))
private theorem fact1434 : CountablyCompactSpace (sp51) :=
  propLogic43 _ («conditional_rule.open-extension-countably-compact» (X := (sp65)))
private theorem fact1435 : CountablyCompactSpace (sp26) :=
  propLogic68 _ _ fact1434 («conditional_rule.closed-extension-countably-compact» (X := (sp51)))
private theorem fact1436 : ¬(FirstCountableTopology (sp26)) :=
  propLogic67 _ _ fact521 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1437 : ¬(PerfectlyNormalSpace (sp26)) :=
  propLogic21 _ _ _ fact1435 fact1436 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp26)))
private theorem fact1438 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic21 _ _ _ fact1433 fact1437 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp26)))
private theorem fact1439 : ¬(Finite (sp26)) :=
  propLogic67 _ _ fact519 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1440 : Countable (sp26) :=
  propLogic68 _ _ fact520 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1441 : ¬(SecondCountableTopology (sp26)) :=
  propLogic67 _ _ fact522 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1442 : BaireSpace (sp26) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1443 : T0Space (sp26) :=
  propLogic68 _ _ fact524 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1444 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic41 _ _ fact1194 («conditional_rule.open-extension-t-d» (X := (sp25)))
private theorem fact1445 : ¬(T1Space (sp7)) :=
  have h3222 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3222
  have _h3221 : Nonempty (sp25) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1446 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have h3226 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3226
  have _h3225 : Nonempty (sp25) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1447 : ¬(T2Space (sp7)) :=
  have h3230 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3230
  have _h3229 : Nonempty (sp25) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1448 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic41 _ _ fact1199 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1449 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic41 _ _ fact1202 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1450 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic41 _ _ fact1205 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1451 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic41 _ _ fact1208 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1452 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic38 _ _ fact1211 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1453 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic41 _ _ fact1214 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1454 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic41 _ _ fact1217 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1455 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic41 _ _ fact1220 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1456 : CompactSpace (sp7) :=
  propLogic43 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1457 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic41 _ _ fact1226 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1458 : ¬(PrespectralSpace (sp7)) :=
  propLogic41 _ _ fact1229 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1459 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic38 _ _ fact1404 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1460 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic41 _ _ fact1406 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1461 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h3260 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3260
  have _h3259 : Nonempty (sp25) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1462 : ¬(Finite (sp7)) :=
  propLogic41 _ _ fact1410 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1463 : Countable (sp7) :=
  propLogic38 _ _ fact1236 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1464 : ¬(FirstCountableTopology (sp7)) :=
  propLogic41 _ _ fact1239 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1465 : ¬(SecondCountableTopology (sp7)) :=
  propLogic41 _ _ fact1242 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1466 : BaireSpace (sp7) :=
  propLogic38 _ _ fact1245 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1467 : T0Space (sp7) :=
  propLogic38 _ _ fact1248 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1468 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic67 _ _ fact549 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1469 : ¬(T1Space (sp39)) :=
  propLogic2 _ _ fact1468 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp39)))
private theorem fact1470 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic67 _ _ fact554 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1471 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic6 _ _ fact1470 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp39)))
private theorem fact1472 : TopologyByExample.PathPreconnectedSpace (sp39) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp61)))
private theorem fact1473 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp61)) :=
  have _h3287 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1474 : ¬(TopologyByExample.ArcConnectedSpace (sp39)) :=
  propLogic46 _ _ fact1473 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp61)))
private theorem fact1475 : ¬(T2Space (sp39)) :=
  propLogic18 _ _ _ fact1472 fact1474 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp39)))
private theorem fact1476 : TopologyByExample.DSpace (sp39) :=
  propLogic68 _ _ fact553 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1477 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic67 _ _ fact555 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1478 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic46 _ _ fact556 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1479 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic100 _ _ _ fact557 fact553 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1480 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic67 _ _ fact558 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1481 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic67 _ _ fact559 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1482 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic67 _ _ fact560 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1483 : CompactSpace (sp39) :=
  propLogic68 _ _ fact561 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1484 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic67 _ _ fact562 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1485 : ¬(PrespectralSpace (sp39)) :=
  propLogic67 _ _ fact563 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1486 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic68 _ _ fact564 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1487 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic67 _ _ fact565 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1488 : LocallyPathConnectedSpace (sp39) :=
  propLogic43 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp61)))
private theorem fact1489 : LocallyConnectedSpace (sp39) :=
  propLogic4 _ _ fact1488 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp39)))
private theorem fact1490 : CountablyCompactSpace (sp61) :=
  propLogic43 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1491 : CountablyCompactSpace (sp39) :=
  propLogic68 _ _ fact1490 («conditional_rule.closed-extension-countably-compact» (X := (sp61)))
private theorem fact1492 : ¬(FirstCountableTopology (sp39)) :=
  propLogic67 _ _ fact569 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1493 : ¬(PerfectlyNormalSpace (sp39)) :=
  propLogic21 _ _ _ fact1491 fact1492 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp39)))
private theorem fact1494 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic21 _ _ _ fact1489 fact1493 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp39)))
private theorem fact1495 : ¬(Finite (sp39)) :=
  propLogic67 _ _ fact567 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1496 : Countable (sp39) :=
  propLogic68 _ _ fact568 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1497 : ¬(SecondCountableTopology (sp39)) :=
  propLogic67 _ _ fact570 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1498 : BaireSpace (sp39) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1499 : T0Space (sp39) :=
  propLogic68 _ _ fact572 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1500 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic41 _ _ fact573 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1501 : ¬(T1Space (sp20)) :=
  have h3343 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3343
  have _h3342 : Nonempty (sp44) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1502 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have h3347 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3347
  have _h3346 : Nonempty (sp44) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1503 : ¬(T2Space (sp20)) :=
  have h3351 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3351
  have _h3350 : Nonempty (sp44) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1504 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic41 _ _ fact577 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1505 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic41 _ _ fact578 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1506 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic41 _ _ fact579 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1507 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic63 _ _ fact580 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1508 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic64 _ _ _ fact581 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1509 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic41 _ _ fact582 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1510 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic41 _ _ fact583 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1511 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic38 _ _ fact584 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1512 : ¬(CompactSpace (sp20)) :=
  propLogic41 _ _ fact585 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1513 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic41 _ _ fact586 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1514 : ¬(PrespectralSpace (sp20)) :=
  propLogic41 _ _ fact587 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1515 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic41 _ _ fact588 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1516 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic41 _ _ fact589 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1517 : ¬(ZeroDimensionalSpace (sp20)) :=
  have h3381 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3381
  have _h3380 : Nonempty (sp44) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1518 : ¬(Finite (sp20)) :=
  propLogic41 _ _ fact591 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1519 : ¬(Countable (sp20)) :=
  propLogic41 _ _ fact592 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1520 : FirstCountableTopology (sp20) :=
  propLogic38 _ _ fact595 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1521 : ¬(SecondCountableTopology (sp20)) :=
  propLogic41 _ _ fact596 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1522 : BaireSpace (sp20) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1523 : T0Space (sp20) :=
  propLogic38 _ _ fact598 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1524 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic67 _ _ fact599 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1525 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic67 _ _ fact603 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1526 : ¬(T1Space (sp5)) :=
  propLogic2 _ _ fact1525 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp5)))
private theorem fact1527 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic67 _ _ fact614 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1528 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic2 _ _ fact1527 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1529 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp23)))
private theorem fact1530 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp23)) :=
  have h3411 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3411
  have _h3410 : Nonempty (sp44) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact1531 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic46 _ _ fact1530 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp23)))
private theorem fact1532 : ¬(T2Space (sp5)) :=
  propLogic18 _ _ _ fact1529 fact1531 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1533 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic67 _ _ fact604 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1534 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic67 _ _ fact605 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1535 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic46 _ _ fact606 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1536 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic69 _ _ _ fact607 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1537 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic67 _ _ fact608 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1538 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic67 _ _ fact609 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1539 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic68 _ _ fact610 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1540 : CompactSpace (sp5) :=
  propLogic68 _ _ fact611 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1541 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic67 _ _ fact612 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1542 : ¬(PrespectralSpace (sp5)) :=
  propLogic67 _ _ fact613 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic67 _ _ fact615 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1544 : PreconnectedSpace (sp5) :=
  propLogic4 _ _ fact1529 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact1545 : ¬(SecondCountableTopology (sp5)) :=
  propLogic67 _ _ fact620 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1546 : ¬(IndiscreteTopology (sp5)) :=
  propLogic6 _ _ fact1545 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp5)))
private theorem fact1547 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic21 _ _ _ fact1544 fact1546 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact1548 : ¬(Finite (sp5)) :=
  propLogic67 _ _ fact617 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1549 : ¬(Countable (sp5)) :=
  propLogic67 _ _ fact618 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1550 : FirstCountableTopology (sp5) :=
  propLogic68 _ _ fact619 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1551 : BaireSpace (sp5) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1552 : T0Space (sp5) :=
  propLogic68 _ _ fact622 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1553 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic41 _ _ fact624 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact1554 : ¬(T1Space (sp2)) :=
  have h3460 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3460
  have h3461 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3461
  have h3459 : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := h3459
  have _h3458 : Nonempty (sp15) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1555 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have h3466 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3466
  have h3467 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3467
  have h3465 : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := h3465
  have _h3464 : Nonempty (sp15) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1556 : ¬(T2Space (sp2)) :=
  have h3472 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3472
  have h3473 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3473
  have h3471 : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := h3471
  have _h3470 : Nonempty (sp15) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1557 : TopologyByExample.DSpace (sp2) :=
  propLogic38 _ _ fact633 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1558 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic41 _ _ fact635 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1559 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic41 _ _ fact637 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1560 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic63 _ _ fact639 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1561 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic64 _ _ _ fact641 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1562 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic41 _ _ fact643 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1563 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic41 _ _ fact645 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1564 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic38 _ _ fact648 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1565 : CompactSpace (sp2) :=
  propLogic38 _ _ fact651 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1566 : LocallyCompactSpace (sp2) :=
  propLogic38 _ _ fact654 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1567 : ¬(PrespectralSpace (sp2)) :=
  propLogic41 _ _ fact656 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1568 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic41 _ _ fact658 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1569 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic41 _ _ fact660 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1570 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h3504 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3504
  have h3505 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3505
  have h3503 : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) := h3503
  have _h3502 : Nonempty (sp15) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1571 : ¬(Finite (sp2)) :=
  propLogic41 _ _ fact664 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1572 : ¬(Countable (sp2)) :=
  propLogic41 _ _ fact666 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1573 : FirstCountableTopology (sp2) :=
  propLogic38 _ _ fact669 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1574 : ¬(SecondCountableTopology (sp2)) :=
  propLogic41 _ _ fact671 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1575 : BaireSpace (sp2) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1576 : T0Space (sp2) :=
  propLogic38 _ _ fact676 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1577 : TopologyByExample.TDSpace (sp49) :=
  propLogic1 _ _ _ Shared03.fact89 Shared03.fact195 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1578 : ¬(T1Space (sp49)) :=
  have _h3522 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3523 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact196 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1579 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3526 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3527 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic61 _ _ _ Shared03.fact190 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1580 : ¬(T2Space (sp49)) :=
  have _h3530 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3531 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact197 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1581 : TopologyByExample.DSpace (sp49) :=
  propLogic1 _ _ _ Shared03.fact108 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1582 : TopologyByExample.SoberSpace (sp49) :=
  propLogic1 _ _ _ Shared03.fact112 Shared03.fact193 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1583 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic0 _ _ fact1582 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1584 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h3540 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3541 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact88 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1585 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h3544 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3545 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic49 _ _ _ _ _ Shared03.fact114 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1586 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h3548 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3549 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact91 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1587 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h3552 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3553 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact90 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1588 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic1 _ _ _ Shared03.fact107 Shared03.fact185 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1589 : CompactSpace (sp49) :=
  propLogic1 _ _ _ Shared03.fact92 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1590 : LocallyCompactSpace (sp49) :=
  propLogic1 _ _ _ Shared03.fact106 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1591 : ¬(PrespectralSpace (sp49)) :=
  have _h3562 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3563 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact105 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1592 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h3566 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3567 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact181 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1593 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h3570 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3571 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact113 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1594 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3574 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3575 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact104 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1595 : ¬(Finite (sp49)) :=
  have _h3578 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3579 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact110 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1596 : ¬(Countable (sp49)) :=
  have _h3582 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3583 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact86 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1597 : FirstCountableTopology (sp49) :=
  propLogic1 _ _ _ Shared03.fact111 Shared03.fact189 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1598 : ¬(SecondCountableTopology (sp49)) :=
  have _h3588 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ Shared03.fact109 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1599 : BaireSpace (sp49) :=
  have _h3591 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3592 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic65 _ _ _ _ _ _ _ Shared03.fact96 Shared03.fact184 Shared03.fact199 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1600 : T0Space (sp49) :=
  propLogic1 _ _ _ Shared03.fact115 Shared03.fact194 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1601 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic41 _ _ fact753 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1602 : ¬(T1Space (sp41)) :=
  have h3600 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3600
  have _h3599 : Nonempty (sp63) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1603 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have h3604 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3604
  have _h3603 : Nonempty (sp63) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1604 : ¬(T2Space (sp41)) :=
  have h3608 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3608
  have _h3607 : Nonempty (sp63) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1605 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic41 _ _ fact757 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1606 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic41 _ _ fact758 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1607 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic41 _ _ fact759 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1608 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic63 _ _ fact760 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1609 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic64 _ _ _ fact761 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1610 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic41 _ _ fact762 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1611 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic41 _ _ fact763 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1612 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic38 _ _ fact764 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1613 : ¬(CompactSpace (sp41)) :=
  propLogic41 _ _ fact765 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1614 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic41 _ _ fact766 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1615 : ¬(PrespectralSpace (sp41)) :=
  propLogic41 _ _ fact767 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1616 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic38 _ _ fact768 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1617 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic41 _ _ fact769 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1618 : ¬(ZeroDimensionalSpace (sp41)) :=
  have h3638 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3638
  have _h3637 : Nonempty (sp63) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1619 : ¬(Finite (sp41)) :=
  propLogic41 _ _ fact771 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1620 : ¬(Countable (sp41)) :=
  propLogic41 _ _ fact772 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1621 : FirstCountableTopology (sp41) :=
  propLogic38 _ _ fact773 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1622 : ¬(SecondCountableTopology (sp41)) :=
  propLogic41 _ _ fact774 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1623 : BaireSpace (sp41) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1624 : T0Space (sp41) :=
  propLogic38 _ _ fact776 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1625 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic67 _ _ fact777 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1626 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic67 _ _ fact781 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1627 : ¬(T1Space (sp21)) :=
  propLogic2 _ _ fact1626 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp21)))
private theorem fact1628 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic67 _ _ fact782 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1629 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic6 _ _ fact1628 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1630 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact1631 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have h3668 : Nonempty TopologyByExample.LongRay := inferInstance
  let : Nonempty TopologyByExample.LongRay := h3668
  have _h3667 : Nonempty (sp63) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1632 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic46 _ _ fact1631 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact1633 : ¬(T2Space (sp21)) :=
  propLogic18 _ _ _ fact1630 fact1632 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1634 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic67 _ _ fact783 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1635 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic46 _ _ fact784 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1636 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic69 _ _ _ fact785 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1637 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic67 _ _ fact786 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1638 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic67 _ _ fact787 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1639 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic68 _ _ fact788 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1640 : CompactSpace (sp21) :=
  propLogic68 _ _ fact789 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1641 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic67 _ _ fact790 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1642 : ¬(PrespectralSpace (sp21)) :=
  propLogic67 _ _ fact791 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1643 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic68 _ _ fact792 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1644 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic67 _ _ fact793 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1645 : PreconnectedSpace (sp21) :=
  propLogic4 _ _ fact1630 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp21)))
private theorem fact1646 : ¬(SecondCountableTopology (sp21)) :=
  propLogic67 _ _ fact798 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1647 : ¬(IndiscreteTopology (sp21)) :=
  propLogic6 _ _ fact1646 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp21)))
private theorem fact1648 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic21 _ _ _ fact1645 fact1647 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp21)))
private theorem fact1649 : ¬(Finite (sp21)) :=
  propLogic67 _ _ fact795 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1650 : ¬(Countable (sp21)) :=
  propLogic67 _ _ fact796 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1651 : FirstCountableTopology (sp21) :=
  propLogic68 _ _ fact797 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1652 : BaireSpace (sp21) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1653 : T0Space (sp21) :=
  propLogic68 _ _ fact800 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1654 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic41 _ _ fact801 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1655 : ¬(T1Space (sp24)) :=
  have h3716 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3716
  have _h3715 : Nonempty (sp47) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1656 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have h3720 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3720
  have _h3719 : Nonempty (sp47) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1657 : ¬(T2Space (sp24)) :=
  have h3724 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3724
  have _h3723 : Nonempty (sp47) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1658 : TopologyByExample.DSpace (sp24) :=
  propLogic38 _ _ fact805 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1659 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic41 _ _ fact806 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1660 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic41 _ _ fact807 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1661 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic63 _ _ fact808 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1662 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic64 _ _ _ fact809 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1663 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic41 _ _ fact810 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1664 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic41 _ _ fact811 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1665 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic38 _ _ fact812 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1666 : CompactSpace (sp24) :=
  propLogic38 _ _ fact813 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1667 : LocallyCompactSpace (sp24) :=
  propLogic38 _ _ fact814 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1668 : ¬(PrespectralSpace (sp24)) :=
  propLogic41 _ _ fact815 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1669 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic38 _ _ fact818 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1670 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic41 _ _ fact819 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1671 : ¬(ZeroDimensionalSpace (sp24)) :=
  have h3754 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3754
  have _h3753 : Nonempty (sp47) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1672 : ¬(Finite (sp24)) :=
  propLogic41 _ _ fact821 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1673 : ¬(Countable (sp24)) :=
  propLogic41 _ _ fact822 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1674 : FirstCountableTopology (sp24) :=
  propLogic38 _ _ fact823 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1675 : ¬(SecondCountableTopology (sp24)) :=
  propLogic41 _ _ fact824 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1676 : BaireSpace (sp24) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1677 : T0Space (sp24) :=
  propLogic38 _ _ fact826 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1678 : TopologyByExample.TDSpace (sp48) :=
  propLogic38 _ _ fact827 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1679 : ¬(T1Space (sp48)) :=
  have h3772 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3772
  have _h3771 : Nonempty (sp64) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1680 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have h3776 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3776
  have _h3775 : Nonempty (sp64) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1681 : ¬(T2Space (sp48)) :=
  have h3780 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3780
  have _h3779 : Nonempty (sp64) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1682 : TopologyByExample.DSpace (sp48) :=
  propLogic38 _ _ fact831 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1683 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic41 _ _ fact832 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1684 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic41 _ _ fact833 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1685 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic63 _ _ fact834 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1686 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic64 _ _ _ fact835 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1687 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic41 _ _ fact836 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1688 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic41 _ _ fact837 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1689 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic38 _ _ fact838 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1690 : CompactSpace (sp48) :=
  propLogic38 _ _ fact839 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1691 : LocallyCompactSpace (sp48) :=
  propLogic38 _ _ fact840 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1692 : ¬(PrespectralSpace (sp48)) :=
  propLogic41 _ _ fact841 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1693 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic38 _ _ fact842 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1694 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic41 _ _ fact843 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1695 : ¬(ZeroDimensionalSpace (sp48)) :=
  have h3810 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3810
  have _h3809 : Nonempty (sp64) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1696 : ¬(Finite (sp48)) :=
  propLogic41 _ _ fact845 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1697 : ¬(Countable (sp48)) :=
  propLogic41 _ _ fact846 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1698 : FirstCountableTopology (sp48) :=
  propLogic38 _ _ fact847 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1699 : ¬(SecondCountableTopology (sp48)) :=
  propLogic41 _ _ fact848 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1700 : BaireSpace (sp48) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1701 : T0Space (sp48) :=
  propLogic38 _ _ fact850 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1702 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic52 _ _ _ Shared01.fact165 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1703 : ¬(T1Space (sp58)) :=
  propLogic52 _ _ _ Shared01.fact185 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1704 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic52 _ _ _ Shared01.fact183 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1705 : ¬(T2Space (sp58)) :=
  propLogic52 _ _ _ Shared01.fact186 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1706 : TopologyByExample.DSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact108 Shared01.fact170 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1707 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact116 Shared01.fact172 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1708 : TopologyByExample.SoberSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact112 Shared01.fact171 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1709 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic50 _ _ _ Shared03.fact88 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1710 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic50 _ _ _ Shared03.fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1711 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic50 _ _ _ Shared03.fact91 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1712 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic50 _ _ _ Shared03.fact90 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1713 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact107 Shared01.fact178 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1714 : CompactSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact92 Shared01.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1715 : LocallyCompactSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact106 Shared01.fact169 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1716 : ¬(PrespectralSpace (sp58)) :=
  propLogic50 _ _ _ Shared03.fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1717 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact98 Shared01.fact175 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1718 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic50 _ _ _ Shared03.fact113 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1719 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic50 _ _ _ Shared03.fact104 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1720 : ¬(Finite (sp58)) :=
  propLogic50 _ _ _ Shared03.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1721 : ¬(Countable (sp58)) :=
  propLogic50 _ _ _ Shared03.fact86 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1722 : FirstCountableTopology (sp58) :=
  propLogic59 _ _ _ Shared03.fact111 Shared01.fact182 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1723 : ¬(SecondCountableTopology (sp58)) :=
  propLogic50 _ _ _ Shared03.fact109 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1724 : BaireSpace (sp58) :=
  propLogic59 _ _ _ Shared03.fact96 Shared01.fact173 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1725 : T0Space (sp58) :=
  propLogic59 _ _ _ Shared03.fact115 Shared01.fact164 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1726 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic41 _ _ fact63 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact1727 : ¬(T1Space (sp37)) :=
  have h3876 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3876
  have h3877 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h3877
  have _h3875 : Nonempty (sp59) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1728 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have h3881 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3881
  have h3882 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h3882
  have _h3880 : Nonempty (sp59) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1729 : ¬(T2Space (sp37)) :=
  have h3886 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3886
  have h3887 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h3887
  have _h3885 : Nonempty (sp59) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1730 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic41 _ _ fact77 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1731 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic41 _ _ fact79 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1732 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic41 _ _ fact84 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1733 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic63 _ _ fact89 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1734 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic64 _ _ _ fact92 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1735 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic41 _ _ fact96 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1736 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic41 _ _ fact98 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1737 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic38 _ _ fact100 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1738 : ¬(CompactSpace (sp37)) :=
  propLogic41 _ _ fact103 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1739 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic41 _ _ fact105 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1740 : ¬(PrespectralSpace (sp37)) :=
  propLogic41 _ _ fact108 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1741 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic41 _ _ fact110 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1742 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic41 _ _ fact113 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1743 : ¬(ZeroDimensionalSpace (sp37)) :=
  have h3917 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3917
  have h3918 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h3918
  have _h3916 : Nonempty (sp59) := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1744 : ¬(Finite (sp37)) :=
  propLogic41 _ _ fact120 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1745 : ¬(Countable (sp37)) :=
  propLogic41 _ _ fact122 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1746 : FirstCountableTopology (sp37) :=
  propLogic38 _ _ fact594 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1747 : SecondCountableTopology (sp37) :=
  propLogic38 _ _ fact851 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1748 : BaireSpace (sp37) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1749 : T0Space (sp37) :=
  propLogic38 _ _ fact129 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1750 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic67 _ _ fact852 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1751 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic67 _ _ fact856 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1752 : ¬(T1Space (sp16)) :=
  propLogic2 _ _ fact1751 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact1753 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic67 _ _ fact867 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1754 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic2 _ _ fact1753 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact1755 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp42)))
private theorem fact1756 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp42)) :=
  have h3948 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3948
  have h3949 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h3949
  have _h3947 : Nonempty (sp59) := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp59)))
private theorem fact1757 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic46 _ _ fact1756 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp42)))
private theorem fact1758 : ¬(T2Space (sp16)) :=
  propLogic18 _ _ _ fact1755 fact1757 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact1759 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic67 _ _ fact857 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1760 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic67 _ _ fact858 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1761 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic46 _ _ fact859 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1762 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic69 _ _ _ fact860 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1763 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic67 _ _ fact861 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1764 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic67 _ _ fact862 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1765 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic68 _ _ fact863 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1766 : CompactSpace (sp16) :=
  propLogic68 _ _ fact864 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1767 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic67 _ _ fact865 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1768 : ¬(PrespectralSpace (sp16)) :=
  propLogic67 _ _ fact866 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1769 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic67 _ _ fact868 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1770 : LocallyPathConnectedSpace (sp16) :=
  propLogic43 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp42)))
private theorem fact1771 : LocallyConnectedSpace (sp16) :=
  propLogic4 _ _ fact1770 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp16)))
private theorem fact1772 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic22 _ _ _ fact1771 fact1761 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp16)))
private theorem fact1773 : ¬(Finite (sp16)) :=
  propLogic67 _ _ fact870 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1774 : ¬(Countable (sp16)) :=
  propLogic67 _ _ fact871 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1775 : FirstCountableTopology (sp16) :=
  propLogic68 _ _ fact872 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1776 : SecondCountableTopology (sp16) :=
  propLogic68 _ _ fact873 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1777 : BaireSpace (sp16) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1778 : T0Space (sp16) :=
  propLogic68 _ _ fact875 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1779 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic67 _ _ fact62 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1780 : ¬(T1Space (sp56)) :=
  have _h3996 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1781 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h3999 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1782 : ¬(T2Space (sp56)) :=
  have _h4002 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1783 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic67 _ _ fact65 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1784 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic67 _ _ fact70 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1785 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic67 _ _ fact83 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1786 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic46 _ _ fact88 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1787 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic69 _ _ _ fact91 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1788 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic67 _ _ fact95 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1789 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic67 _ _ fact94 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1790 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic68 _ _ fact81 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1791 : ¬(CompactSpace (sp56)) :=
  propLogic67 _ _ fact102 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1792 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic67 _ _ fact82 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1793 : ¬(PrespectralSpace (sp56)) :=
  propLogic67 _ _ fact107 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1794 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic68 _ _ fact278 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1795 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic67 _ _ fact112 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1796 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h4031 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1797 : ¬(Finite (sp56)) :=
  propLogic67 _ _ fact119 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1798 : ¬(Countable (sp56)) :=
  propLogic67 _ _ fact87 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1799 : FirstCountableTopology (sp56) :=
  propLogic68 _ _ fact593 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1800 : SecondCountableTopology (sp56) :=
  propLogic68 _ _ fact86 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1801 : BaireSpace (sp56) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1802 : T0Space (sp56) :=
  propLogic68 _ _ fact69 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1803 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic67 _ _ fact876 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1804 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic67 _ _ fact880 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1805 : ¬(T1Space (sp38)) :=
  propLogic2 _ _ fact1804 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp38)))
private theorem fact1806 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic67 _ _ fact881 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1807 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic6 _ _ fact1806 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp38)))
private theorem fact1808 : TopologyByExample.PathPreconnectedSpace (sp38) :=
  propLogic43 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact1809 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  have _h4060 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1810 : ¬(TopologyByExample.ArcConnectedSpace (sp38)) :=
  propLogic46 _ _ fact1809 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact1811 : ¬(T2Space (sp38)) :=
  propLogic18 _ _ _ fact1808 fact1810 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp38)))
private theorem fact1812 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic67 _ _ fact882 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1813 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic46 _ _ fact883 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1814 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic69 _ _ _ fact884 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1815 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic67 _ _ fact885 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1816 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic67 _ _ fact886 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1817 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic68 _ _ fact887 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1818 : CompactSpace (sp38) :=
  propLogic68 _ _ fact888 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1819 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic67 _ _ fact889 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1820 : ¬(PrespectralSpace (sp38)) :=
  propLogic67 _ _ fact890 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1821 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic68 _ _ fact891 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1822 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic67 _ _ fact892 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1823 : LocallyPathConnectedSpace (sp38) :=
  propLogic43 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp60)))
private theorem fact1824 : LocallyConnectedSpace (sp38) :=
  propLogic4 _ _ fact1823 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp38)))
private theorem fact1825 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic22 _ _ _ fact1824 fact1813 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp38)))
private theorem fact1826 : ¬(Finite (sp38)) :=
  propLogic67 _ _ fact894 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1827 : ¬(Countable (sp38)) :=
  propLogic67 _ _ fact895 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1828 : FirstCountableTopology (sp38) :=
  propLogic68 _ _ fact896 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1829 : SecondCountableTopology (sp38) :=
  propLogic68 _ _ fact897 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1830 : BaireSpace (sp38) :=
  propLogic43 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1831 : T0Space (sp38) :=
  propLogic68 _ _ fact899 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1832 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact1381 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1833 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact1832 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1834 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic9 _ _ _ fact1356 fact1833 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1835 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic10 _ _ _ fact1357 fact1834 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1836 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic22 _ _ _ fact1355 fact1381 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1837 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact1836 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1838 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact1837 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1839 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact1838 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1840 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic19 _ _ _ fact1367 fact1837 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1841 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1842 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact1841 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1843 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact1842 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1844 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact1837 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1845 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1843 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1846 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1843 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1847 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1386 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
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
theorem witness12 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact32, fact33, fact34, fact35, fact37, fact38, fact39, fact40, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact51, fact52, fact53, fact54, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (272 : Nat).testBit i.val) :=
  Core.mk_realises 272 (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact61, realises12⟩
-- 00000000000100000000000: sum(spec-reals, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact64, fact68, fact73, fact76, fact78, fact80, fact85, fact90, fact93, fact97, fact99, fact101, fact104, fact106, fact109, fact111, fact114, fact118, fact121, fact123, fact124, fact125, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (2048 : Nat).testBit i.val) :=
  Core.mk_realises 2048 (dec_false fact64) (dec_false fact68) (dec_false fact73) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_false fact85) (dec_false fact90) (dec_false fact93) (dec_false fact97) (dec_false fact99) (dec_true fact101) (dec_false fact104) (dec_false fact106) (dec_false fact109) (dec_false fact111) (dec_false fact114) (dec_false fact118) (dec_false fact121) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact130, realises13⟩
-- 00000000100010000000000: open-extension(sum(real-scott, sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) := ⟨fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4352 : Nat).testBit i.val) :=
  Core.mk_realises 4352 (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact154, realises24⟩
-- 00001000100010000000000: open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4368 : Nat).testBit i.val) :=
  Core.mk_realises 4368 (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact178, realises25⟩
-- 00000000000110000000000: open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (6144 : Nat).testBit i.val) :=
  Core.mk_realises 6144 (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact202, realises26⟩
-- 00000000100000010000000: sum(real-scott, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33024 : Nat).testBit i.val) :=
  Core.mk_realises 33024 (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact226, realises73⟩
-- 00001000100000010000000: sum(either-or, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact227, fact229, fact231, fact233, fact235, fact236, fact237, fact238, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact248, fact250, fact252, fact254, fact256, fact257, fact259, fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33040 : Nat).testBit i.val) :=
  Core.mk_realises 33040 (dec_false fact227) (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact248) (dec_false fact250) (dec_false fact252) (dec_false fact254) (dec_false fact256) (dec_false fact257) (dec_false fact259) (dec_false fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact262, realises74⟩
-- 00000000000100010000000: sum(spec-reals, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (34816 : Nat).testBit i.val) :=
  Core.mk_realises 34816 (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (34816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact287, realises75⟩
-- 00000000100010010000000: open-extension(sum(real-scott, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37120 : Nat).testBit i.val) :=
  Core.mk_realises 37120 (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact311, realises87⟩
-- 00001000100010010000000: open-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37136 : Nat).testBit i.val) :=
  Core.mk_realises 37136 (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact335, realises88⟩
-- 00000000000110010000000: open-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (38912 : Nat).testBit i.val) :=
  Core.mk_realises 38912 (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_true fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (38912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact359, realises89⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact360, fact361, fact362, fact363, fact365, fact366, fact367, fact368, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact378, fact379, fact380, fact381, fact383, fact384, fact385, fact386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact388, realises142⟩
-- 00001000100000000001000: sum(johnstone-dcpo, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact8, fact397, fact11, fact13, fact398, fact16, fact399, fact19, fact400, fact401, fact402, fact403, fact25, fact27, fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524560 : Nat).testBit i.val) :=
  Core.mk_realises 524560 (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact8) (dec_false fact397) (dec_false fact11) (dec_false fact13) (dec_false fact398) (dec_false fact16) (dec_false fact399) (dec_false fact19) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_false fact25) (dec_false fact27) (dec_false fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact30, realises143⟩
-- 00000000100010000001000: open-extension(sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528640 : Nat).testBit i.val) :=
  Core.mk_realises 528640 (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact428, realises154⟩
-- 00001000100010000001000: open-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (528656 : Nat).testBit i.val) :=
  Core.mk_realises 528656 (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact452, realises155⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_true fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact476, realises168⟩
-- 00000000100000010001000: sum(johnstone-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (557312 : Nat).testBit i.val) :=
  Core.mk_realises 557312 (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_true fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact500, realises180⟩
-- 00001000100000010001000: johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared00.fact169, Shared00.fact171, Shared00.fact165, Shared00.fact172, Shared00.fact162, Shared00.fact164, Shared00.fact168, Shared00.fact151, Shared00.fact167, Shared00.fact155, Shared00.fact154, Shared00.fact159, Shared00.fact158, Shared00.fact160, Shared00.fact161, Shared00.fact157, Shared00.fact166, Shared00.fact174, Shared00.fact163, Shared00.fact152, Shared00.fact150, Shared00.fact153, Shared00.fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared00.fact169) (dec_false Shared00.fact171) (dec_false Shared00.fact165) (dec_false Shared00.fact172) (dec_true Shared00.fact162) (dec_false Shared00.fact164) (dec_false Shared00.fact168) (dec_false Shared00.fact151) (dec_true Shared00.fact167) (dec_false Shared00.fact155) (dec_false Shared00.fact154) (dec_false Shared00.fact159) (dec_false Shared00.fact158) (dec_false Shared00.fact160) (dec_false Shared00.fact161) (dec_true Shared00.fact157) (dec_false Shared00.fact166) (dec_false Shared00.fact174) (dec_false Shared00.fact163) (dec_true Shared00.fact152) (dec_false Shared00.fact150) (dec_false Shared00.fact153) (dec_false Shared00.fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared00.fact170, realises181⟩
-- 00001000000010010001000: open-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (561168 : Nat).testBit i.val) :=
  Core.mk_realises 561168 (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_true fact513) (dec_false fact514) (dec_false fact515) (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_true fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact524, realises184⟩
-- 00000000100010010001000: open-extension(sum(johnstone-dcpo, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (561408 : Nat).testBit i.val) :=
  Core.mk_realises 561408 (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_true fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact548, realises193⟩
-- 00001000100010010001000: open-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (561424 : Nat).testBit i.val) :=
  Core.mk_realises 561424 (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_true fact561) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_true fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact572, realises194⟩
-- 00000000000100000000100: sum(long-ray, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact595, fact596, fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_true fact595) (dec_false fact596) (dec_false fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact598, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_true fact619) (dec_false fact620) (dec_false fact621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact622, realises226⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact624, fact626, fact628, fact630, fact633, fact635, fact637, fact639, fact641, fact643, fact645, fact648, fact651, fact654, fact656, fact658, fact660, fact662, fact664, fact666, fact669, fact671, fact673⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact624) (dec_false fact626) (dec_false fact628) (dec_false fact630) (dec_true fact633) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_false fact641) (dec_false fact643) (dec_false fact645) (dec_true fact648) (dec_true fact651) (dec_true fact654) (dec_false fact656) (dec_false fact658) (dec_false fact660) (dec_false fact662) (dec_false fact664) (dec_false fact666) (dec_true fact669) (dec_false fact671) (dec_false fact673)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact676, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact678, fact680, fact682, fact684, fact686, fact688, fact690, fact691, fact692, fact693, fact694, fact696, fact698, fact700, fact701, fact703, fact704, fact705, fact706, fact707, fact709, fact710, fact712⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact678) (dec_false fact680) (dec_false fact682) (dec_false fact684) (dec_true fact686) (dec_false fact688) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact696) (dec_true fact698) (dec_true fact700) (dec_false fact701) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact709) (dec_false fact710) (dec_false fact712)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact714, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact716, fact718, fact720, fact722, fact724, fact726, fact728, fact729, fact730, fact731, fact732, fact734, fact736, fact738, fact739, fact741, fact742, fact743, fact744, fact745, fact747, fact748, fact750⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true fact716) (dec_true fact718) (dec_false fact720) (dec_false fact722) (dec_true fact724) (dec_false fact726) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact734) (dec_true fact736) (dec_true fact738) (dec_false fact739) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact747) (dec_false fact748) (dec_false fact750)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact752, realises239⟩
-- 00000000000100010000100: sum(long-ray, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness271 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises271 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  Core.mk_realises 1083392 (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_false fact774) (dec_false fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact776, realises271⟩
-- 00000000000110010000100: open-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness278 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises278 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  Core.mk_realises 1087488 (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_false fact798) (dec_false fact799)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact800, realises278⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_false fact815) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact826, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_true fact839) (dec_true fact840) (dec_false fact841) (dec_true fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_false fact849)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact850, realises291⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact63, fact67, fact72, fact75, fact77, fact79, fact84, fact89, fact92, fact96, fact98, fact100, fact103, fact105, fact108, fact110, fact113, fact117, fact120, fact122, fact594, fact851, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact63) (dec_false fact67) (dec_false fact72) (dec_false fact75) (dec_false fact77) (dec_false fact79) (dec_false fact84) (dec_false fact89) (dec_false fact92) (dec_false fact96) (dec_false fact98) (dec_true fact100) (dec_false fact103) (dec_false fact105) (dec_false fact108) (dec_false fact110) (dec_false fact113) (dec_false fact117) (dec_false fact120) (dec_false fact122) (dec_true fact594) (dec_true fact851) (dec_false fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact129, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_true fact872) (dec_true fact873) (dec_false fact874)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact875, realises338⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨fact62, fact66, fact71, fact74, fact65, fact70, fact83, fact88, fact91, fact95, fact94, fact81, fact102, fact82, fact107, fact278, fact112, fact116, fact119, fact87, fact593, fact86, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false fact62) (dec_false fact66) (dec_false fact71) (dec_false fact74) (dec_false fact65) (dec_false fact70) (dec_false fact83) (dec_false fact88) (dec_false fact91) (dec_false fact95) (dec_false fact94) (dec_true fact81) (dec_false fact102) (dec_false fact82) (dec_false fact107) (dec_true fact278) (dec_false fact112) (dec_false fact116) (dec_false fact119) (dec_false fact87) (dec_true fact593) (dec_true fact86) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, fact69, realises379⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_true fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_true fact896) (dec_true fact897) (dec_false fact898)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact899, realises386⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_true fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact923, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact947, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact950, fact951, fact955, fact959, fact962, fact965, fact968, fact971, fact974, fact977, fact980, fact983, fact985, fact988, fact991, fact954, fact994, fact1003, fact1006, fact1009, fact1001, fact1012, fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact950) (dec_false fact951) (dec_false fact955) (dec_false fact959) (dec_true fact962) (dec_false fact965) (dec_false fact968) (dec_false fact971) (dec_false fact974) (dec_false fact977) (dec_false fact980) (dec_false fact983) (dec_true fact985) (dec_false fact988) (dec_false fact991) (dec_false fact954) (dec_false fact994) (dec_false fact1003) (dec_false fact1006) (dec_false fact1009) (dec_false fact1001) (dec_false fact1012) (dec_true fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1016, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact1017, fact1018, fact1020, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1019, fact1036, fact1043, fact1044, fact1045, fact1041, fact1046, fact1047⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact1017) (dec_false fact1018) (dec_false fact1020) (dec_false fact1024) (dec_true fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1019) (dec_false fact1036) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1041) (dec_false fact1046) (dec_true fact1047)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact1048, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1049, fact1051, fact1053, fact1057, fact1050, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1052, fact1068, fact1075, fact1076, fact1077, fact1073, fact1078, fact1079⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact1049) (dec_false fact1051) (dec_false fact1053) (dec_false fact1057) (dec_false fact1050) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1052) (dec_false fact1068) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1073) (dec_false fact1078) (dec_true fact1079)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1080, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1104, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1128, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1129, fact1130, fact1132, fact1136, fact1137, fact1131, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1155, fact1156, fact1157, fact1153, fact1158, fact1159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1129) (dec_false fact1130) (dec_false fact1132) (dec_false fact1136) (dec_true fact1137) (dec_false fact1131) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1153) (dec_false fact1158) (dec_true fact1159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1160, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1161, fact1163, fact1165, fact1169, fact1162, fact1164, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1187, fact1188, fact1189, fact1185, fact1190, fact1191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1161) (dec_false fact1163) (dec_false fact1165) (dec_false fact1169) (dec_false fact1162) (dec_false fact1164) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1185) (dec_false fact1190) (dec_true fact1191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1192, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1195, fact1196, fact1197, fact1198, fact1200, fact1203, fact1206, fact1209, fact1212, fact1215, fact1218, fact1221, fact1224, fact1227, fact1230, fact1231, fact1232, fact1233, fact1234, fact1237, fact1240, fact1243, fact1246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1200) (dec_false fact1203) (dec_false fact1206) (dec_false fact1209) (dec_true fact1212) (dec_false fact1215) (dec_false fact1218) (dec_false fact1221) (dec_false fact1224) (dec_false fact1227) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1237) (dec_false fact1240) (dec_false fact1243) (dec_true fact1246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1249, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1273, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_true fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1297, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1298, fact1299, fact1301, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1300, fact1317, fact1324, fact1325, fact1326, fact1322, fact1327, fact1328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1298) (dec_false fact1299) (dec_false fact1301) (dec_false fact1305) (dec_true fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1300) (dec_false fact1317) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1322) (dec_false fact1327) (dec_true fact1328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1329, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1353, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1358, fact1359, fact1361, fact1362, fact1364, fact1366, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1378, fact1379, fact1384, fact1385, fact1390, fact1391, fact1392, fact1394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1358) (dec_true fact1359) (dec_true fact1361) (dec_true fact1362) (dec_true fact1364) (dec_true fact1366) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1378) (dec_false fact1379) (dec_false fact1384) (dec_false fact1385) (dec_true fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1396, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1194, fact1398, fact1400, fact1402, fact1199, fact1202, fact1205, fact1208, fact1211, fact1214, fact1217, fact1220, fact1223, fact1226, fact1229, fact1404, fact1406, fact1408, fact1410, fact1236, fact1239, fact1242, fact1245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1194) (dec_false fact1398) (dec_false fact1400) (dec_false fact1402) (dec_false fact1199) (dec_false fact1202) (dec_false fact1205) (dec_false fact1208) (dec_true fact1211) (dec_false fact1214) (dec_false fact1217) (dec_false fact1220) (dec_false fact1223) (dec_false fact1226) (dec_false fact1229) (dec_true fact1404) (dec_false fact1406) (dec_false fact1408) (dec_false fact1410) (dec_true fact1236) (dec_false fact1239) (dec_false fact1242) (dec_true fact1245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1248, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨fact1193, fact1397, fact1399, fact1401, fact1411, fact1201, fact1204, fact1207, fact1210, fact1213, fact1216, fact1219, fact1222, fact1225, fact1228, fact1403, fact1405, fact1407, fact1409, fact1235, fact1238, fact1241, fact1244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false fact1193) (dec_false fact1397) (dec_false fact1399) (dec_false fact1401) (dec_true fact1411) (dec_false fact1201) (dec_false fact1204) (dec_false fact1207) (dec_true fact1210) (dec_false fact1213) (dec_false fact1216) (dec_false fact1219) (dec_false fact1222) (dec_false fact1225) (dec_false fact1228) (dec_true fact1403) (dec_false fact1405) (dec_false fact1407) (dec_false fact1409) (dec_true fact1235) (dec_false fact1238) (dec_false fact1241) (dec_true fact1244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact1247, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1412, fact1413, fact1415, fact1419, fact1420, fact1414, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1438, fact1439, fact1440, fact1436, fact1441, fact1442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1412) (dec_false fact1413) (dec_false fact1415) (dec_false fact1419) (dec_true fact1420) (dec_false fact1414) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_false fact1431) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1436) (dec_false fact1441) (dec_true fact1442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1443, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_true fact1463) (dec_false fact1464) (dec_false fact1465) (dec_true fact1466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1467, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1468, fact1469, fact1471, fact1475, fact1476, fact1470, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1494, fact1495, fact1496, fact1492, fact1497, fact1498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1468) (dec_false fact1469) (dec_false fact1471) (dec_false fact1475) (dec_true fact1476) (dec_false fact1470) (dec_false fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_false fact1492) (dec_false fact1497) (dec_true fact1498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1499, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_false fact1521) (dec_true fact1522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1523, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1524, fact1526, fact1528, fact1532, fact1525, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1527, fact1543, fact1547, fact1548, fact1549, fact1550, fact1545, fact1551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1524) (dec_false fact1526) (dec_false fact1528) (dec_false fact1532) (dec_false fact1525) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_true fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1527) (dec_false fact1543) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_false fact1545) (dec_true fact1551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1552, realises755⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_false fact1574) (dec_true fact1575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1576, realises770⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1577, fact1578, fact1579, fact1580, fact1581, fact1583, fact1582, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_true fact1583) (dec_true fact1582) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_true fact1599)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1600, realises773⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_true fact1623)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1624, realises817⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1625, fact1627, fact1629, fact1633, fact1626, fact1628, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1648, fact1649, fact1650, fact1651, fact1646, fact1652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1625) (dec_false fact1627) (dec_false fact1629) (dec_false fact1633) (dec_false fact1626) (dec_false fact1628) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_true fact1639) (dec_true fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_false fact1644) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_false fact1646) (dec_true fact1652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1653, realises824⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_true fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_false fact1668) (dec_true fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_true fact1674) (dec_false fact1675) (dec_true fact1676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1677, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_true fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691) (dec_false fact1692) (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_false fact1699) (dec_true fact1700)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1701, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_true fact1713) (dec_true fact1714) (dec_true fact1715) (dec_false fact1716) (dec_true fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_false fact1723) (dec_true fact1724)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1725, realises841⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_true fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1749, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1750, fact1752, fact1754, fact1758, fact1751, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1753, fact1769, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1750) (dec_false fact1752) (dec_false fact1754) (dec_false fact1758) (dec_false fact1751) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_true fact1765) (dec_true fact1766) (dec_false fact1767) (dec_false fact1768) (dec_false fact1753) (dec_false fact1769) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_true fact1775) (dec_true fact1776) (dec_true fact1777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1778, realises902⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_true fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_true fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_true fact1799) (dec_true fact1800) (dec_true fact1801)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1802, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1803, fact1805, fact1807, fact1811, fact1804, fact1806, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1803) (dec_false fact1805) (dec_false fact1807) (dec_false fact1811) (dec_false fact1804) (dec_false fact1806) (dec_false fact1812) (dec_false fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_true fact1817) (dec_true fact1818) (dec_false fact1819) (dec_false fact1820) (dec_true fact1821) (dec_false fact1822) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_true fact1828) (dec_true fact1829) (dec_true fact1830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1831, realises965⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1357, fact1356, fact1360, fact1355, fact1363, fact1365, fact1367, fact1834, fact1835, fact1839, fact1838, fact1840, fact1843, fact1837, fact1844, fact1377, fact1845, fact1383, fact1846, fact1389, fact1847, fact1386, fact1393⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1357) (dec_true fact1356) (dec_true fact1360) (dec_true fact1355) (dec_true fact1363) (dec_true fact1365) (dec_true fact1367) (dec_false fact1834) (dec_false fact1835) (dec_false fact1839) (dec_false fact1838) (dec_false fact1840) (dec_false fact1843) (dec_false fact1837) (dec_false fact1844) (dec_true fact1377) (dec_false fact1845) (dec_false fact1383) (dec_false fact1846) (dec_true fact1389) (dec_true fact1847) (dec_true fact1386) (dec_true fact1393)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1395, realises1064⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
