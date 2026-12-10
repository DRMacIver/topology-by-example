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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp27 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp31 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp35 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp39 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp42 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp43 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp45 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp46 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp47 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp51 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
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
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic70 _ _ _ Shared03.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1 : ¬(T1Space (sp42)) :=
  propLogic70 _ _ _ Shared02.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic70 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact3 : ¬(T2Space (sp42)) :=
  propLogic70 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact4 : TopologyByExample.DSpace (sp42) :=
  propLogic76 _ _ _ Shared03.fact28 Shared03.fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic70 _ _ _ Shared03.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic70 _ _ _ Shared03.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic70 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact8 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic76 _ _ _ Shared03.fact27 Shared03.fact643 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic70 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic70 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic70 _ _ _ Shared03.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact12 : ¬(CompactSpace (sp42)) :=
  propLogic70 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact13 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic70 _ _ _ Shared03.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact14 : ¬(PrespectralSpace (sp42)) :=
  propLogic70 _ _ _ Shared03.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic67 _ _ _ Shared03.fact623 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic70 _ _ _ Shared03.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic70 _ _ _ Shared02.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact18 : ¬(Finite (sp42)) :=
  propLogic70 _ _ _ Shared03.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact19 : ¬(Countable (sp42)) :=
  propLogic67 _ _ _ Shared03.fact632 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact20 : ¬(FirstCountableTopology (sp42)) :=
  propLogic70 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact21 : ¬(SecondCountableTopology (sp42)) :=
  propLogic70 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact22 : ¬(BaireSpace (sp42)) :=
  propLogic70 _ _ _ Shared02.fact175 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact23 : T0Space (sp42) :=
  propLogic76 _ _ _ Shared03.fact36 Shared03.fact652 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact24 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25 : Nonempty TopologyByExample.Telophase := by
  have h51 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition26 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h53 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h53
private theorem fact27 : ¬(TopologyByExample.TDSpace (sp59)) :=
  have _h52 : Nonempty TopologyByExample.Telophase := condition25
  have _h54 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact24 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact28 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic67 _ _ _ fact27 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact29 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem fact30 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact31 : ¬(T1Space (sp59)) :=
  have _h61 : Nonempty TopologyByExample.Telophase := condition25
  have _h62 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact30 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact32 : ¬(T1Space (sp31)) :=
  propLogic67 _ _ _ fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact33 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem fact34 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic14 _ _ _ fact33 fact29 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact35 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h71 : Nonempty TopologyByExample.Telophase := condition25
  have _h72 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic71 _ _ _ fact35 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact37 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic67 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact38 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact39 : ¬(T2Space (sp59)) :=
  have _h79 : Nonempty TopologyByExample.Telophase := condition25
  have _h80 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact38 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact40 : ¬(T2Space (sp31)) :=
  propLogic67 _ _ _ fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact41 : ¬(TopologyByExample.DSpace (sp59)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition25
  have _h86 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact29 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact42 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic67 _ _ _ fact41 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact43 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  have _h91 : Nonempty TopologyByExample.Telophase := condition25
  have _h92 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic72 _ _ _ _ _ fact34 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact44 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic67 _ _ _ fact43 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact45 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
private theorem fact46 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem fact47 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic6 _ _ _ fact45 fact46 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact48 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  have _h99 : Nonempty TopologyByExample.Telophase := condition25
  have _h100 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact47 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact49 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic67 _ _ _ fact48 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact50 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact51 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
private theorem fact52 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic52 _ _ _ _ fact33 fact50 fact51 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact53 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h107 : Nonempty TopologyByExample.Telophase := condition25
  have _h108 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact52 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact54 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic67 _ _ _ fact53 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact55 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h113 : Nonempty TopologyByExample.Telophase := condition25
  have _h114 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic72 _ _ _ _ _ fact55 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact57 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic67 _ _ _ fact56 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact58 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact59 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h123 : Nonempty TopologyByExample.Telophase := condition25
  have _h124 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact59 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic67 _ _ _ fact60 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h129 : Nonempty TopologyByExample.Telophase := condition25
  have _h130 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact58 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact63 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic67 _ _ _ fact62 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact64 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic29 _ _ _ Shared03.fact675 fact45 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact65 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic76 _ _ _ Shared02.fact500 fact64 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact66 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem fact67 : ¬(CompactSpace (sp59)) :=
  have _h139 : Nonempty TopologyByExample.Telophase := condition25
  have _h140 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact66 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact68 : ¬(CompactSpace (sp31)) :=
  propLogic67 _ _ _ fact67 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact69 : ¬(LocallyCompactSpace (sp59)) :=
  have _h145 : Nonempty TopologyByExample.Telophase := condition25
  have _h146 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic71 _ _ _ fact46 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact70 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic67 _ _ _ fact69 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact71 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact72 : ¬(PrespectralSpace (sp59)) :=
  have _h153 : Nonempty TopologyByExample.Telophase := condition25
  have _h154 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact71 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact73 : ¬(PrespectralSpace (sp31)) :=
  propLogic67 _ _ _ fact72 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact74 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h159 : Nonempty TopologyByExample.Telophase := condition25
  have _h160 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic75 _ _ _ _ _ Shared03.fact669 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact75 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic67 _ _ _ fact74 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact76 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact77 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h167 : Nonempty TopologyByExample.Telophase := condition25
  have _h168 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact76 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic67 _ _ _ fact77 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact79 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact80 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic6 _ _ _ fact33 fact79 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h177 : Nonempty TopologyByExample.Telophase := condition25
  have _h178 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact80 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact82 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic67 _ _ _ fact81 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact83 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact84 : ¬(Finite (sp59)) :=
  have _h185 : Nonempty TopologyByExample.Telophase := condition25
  have _h186 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact83 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact85 : ¬(Finite (sp31)) :=
  propLogic67 _ _ _ fact84 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact86 : ¬(Countable (sp59)) :=
  have _h191 : Nonempty TopologyByExample.Telophase := condition25
  have _h192 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic67 _ _ _ fact51 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact87 : ¬(Countable (sp31)) :=
  propLogic67 _ _ _ fact86 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact88 : ¬(FirstCountableTopology (sp31)) :=
  propLogic70 _ _ _ Shared02.fact481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact89 : ¬(SecondCountableTopology (sp31)) :=
  propLogic70 _ _ _ Shared02.fact564 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact90 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact91 : ¬(BaireSpace (sp59)) :=
  have _h201 : Nonempty TopologyByExample.Telophase := condition25
  have _h202 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic78 _ _ _ _ _ _ _ fact90 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact92 : ¬(BaireSpace (sp31)) :=
  propLogic67 _ _ _ fact91 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact93 : T0Space (sp59) :=
  propLogic29 _ _ _ Shared03.fact696 fact33 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact94 : T0Space (sp31) :=
  propLogic76 _ _ _ Shared02.fact517 fact93 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact95 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact982 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition96 : Nonempty TopologyByExample.RealScottSpace := by
  have h213 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition97 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp54)) := by
  have h214 : Nonempty TopologyByExample.RealScottSpace := condition96
  let : Nonempty TopologyByExample.RealScottSpace := h214
  have h212 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp54)) := inferInstance
  exact h212
private theorem fact98 : ¬(T1Space (sp8)) :=
  have _h215 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp54)) := condition97
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact99 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h218 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp54)) := condition97
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact100 : ¬(T2Space (sp8)) :=
  have _h221 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp54)) := condition97
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact101 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact961 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact102 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact986 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact103 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact980 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact104 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic43 _ _ Shared01.fact941 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact105 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic45 _ _ Shared01.fact975 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact106 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact944 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact107 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact952 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact108 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact958 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact109 : CompactSpace (sp8) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact110 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact969 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact111 : ¬(PrespectralSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact955 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact112 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact954 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact113 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact971 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact114 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h250 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp54)) := condition97
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact115 : ¬(Finite (sp8)) :=
  propLogic43 _ _ Shared01.fact964 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact116 : ¬(Countable (sp8)) :=
  propLogic43 _ _ Shared01.fact959 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact117 : ¬(FirstCountableTopology (sp8)) :=
  propLogic43 _ _ Shared01.fact966 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact118 : ¬(SecondCountableTopology (sp8)) :=
  propLogic43 _ _ Shared01.fact977 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact119 : ¬(BaireSpace (sp8)) :=
  propLogic43 _ _ Shared01.fact946 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact120 : T0Space (sp8) :=
  propLogic45 _ _ Shared01.fact985 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp54))))
private theorem fact121 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic43 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h268 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty (sp42) := by
  have h269 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition122
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h269
  have h267 : Nonempty (sp42) := inferInstance
  exact h267
private theorem fact124 : ¬(T1Space (sp21)) :=
  have _h270 : Nonempty (sp42) := condition123
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h273 : Nonempty (sp42) := condition123
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact126 : ¬(T2Space (sp21)) :=
  have _h276 : Nonempty (sp42) := condition123
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact127 : TopologyByExample.DSpace (sp21) :=
  propLogic45 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact128 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic43 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact129 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic43 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact130 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic43 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact131 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic45 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact132 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic43 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact133 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic43 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact134 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic43 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact135 : CompactSpace (sp21) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact136 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic43 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact137 : ¬(PrespectralSpace (sp21)) :=
  propLogic43 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact138 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic43 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic43 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h305 : Nonempty (sp42) := condition123
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact141 : ¬(Finite (sp21)) :=
  propLogic43 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact142 : ¬(Countable (sp21)) :=
  propLogic43 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact143 : ¬(FirstCountableTopology (sp21)) :=
  propLogic43 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact144 : ¬(SecondCountableTopology (sp21)) :=
  propLogic43 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact145 : ¬(BaireSpace (sp21)) :=
  propLogic43 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact146 : T0Space (sp21) :=
  propLogic45 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact147 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic43 _ _ fact28 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition148 : Nonempty TopologyByExample.SpecRealSpace := by
  have h323 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition149 : Nonempty (sp31) := by
  have h324 : Nonempty TopologyByExample.SpecRealSpace := condition148
  let : Nonempty TopologyByExample.SpecRealSpace := h324
  have h322 : Nonempty (sp31) := inferInstance
  exact h322
private theorem fact150 : ¬(T1Space (sp14)) :=
  have _h325 : Nonempty (sp31) := condition149
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact151 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h328 : Nonempty (sp31) := condition149
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact152 : ¬(T2Space (sp14)) :=
  have _h331 : Nonempty (sp31) := condition149
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact153 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic43 _ _ fact42 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact154 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic43 _ _ fact44 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact155 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic43 _ _ fact49 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact156 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic43 _ _ fact54 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact157 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic43 _ _ fact57 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact158 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic43 _ _ fact61 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact159 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic43 _ _ fact63 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact160 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic45 _ _ fact65 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact161 : CompactSpace (sp14) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact162 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic43 _ _ fact70 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact163 : ¬(PrespectralSpace (sp14)) :=
  propLogic43 _ _ fact73 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact164 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic43 _ _ fact75 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact165 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic43 _ _ fact78 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact166 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h360 : Nonempty (sp31) := condition149
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact167 : ¬(Finite (sp14)) :=
  propLogic43 _ _ fact85 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact168 : ¬(Countable (sp14)) :=
  propLogic43 _ _ fact87 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact169 : ¬(FirstCountableTopology (sp14)) :=
  propLogic43 _ _ fact88 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact170 : ¬(SecondCountableTopology (sp14)) :=
  propLogic43 _ _ fact89 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact171 : ¬(BaireSpace (sp14)) :=
  propLogic43 _ _ fact92 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact172 : T0Space (sp14) :=
  propLogic45 _ _ fact94 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact173 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact174 : ¬(T1Space (sp52)) :=
  propLogic67 _ _ _ Shared02.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact175 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic67 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact176 : ¬(T2Space (sp52)) :=
  propLogic67 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact177 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic70 _ _ _ Shared03.fact917 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact178 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact179 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact180 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic67 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact181 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact922 Shared03.fact27 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact182 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact183 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact184 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact185 : ¬(CompactSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact186 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact187 : ¬(PrespectralSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact188 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact907 Shared03.fact10 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact189 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact190 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic67 _ _ _ Shared02.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact191 : ¬(Finite (sp52)) :=
  propLogic67 _ _ _ Shared03.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact192 : ¬(Countable (sp52)) :=
  propLogic70 _ _ _ Shared03.fact898 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact193 : ¬(FirstCountableTopology (sp52)) :=
  propLogic67 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact194 : ¬(SecondCountableTopology (sp52)) :=
  propLogic67 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact195 : ¬(BaireSpace (sp52)) :=
  propLogic67 _ _ _ Shared02.fact175 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact196 : T0Space (sp52) :=
  propLogic76 _ _ _ Shared03.fact896 Shared03.fact36 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact197 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact198 : ¬(T1Space (sp35)) :=
  propLogic70 _ _ _ Shared00.fact122 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact199 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic70 _ _ _ Shared00.fact102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact200 : ¬(T2Space (sp35)) :=
  propLogic70 _ _ _ Shared00.fact124 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact201 : TopologyByExample.DSpace (sp35) :=
  propLogic76 _ _ _ Shared00.fact90 Shared03.fact28 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact202 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact203 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact204 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic67 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact205 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic76 _ _ _ Shared00.fact107 Shared03.fact27 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact206 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact207 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact208 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact209 : ¬(CompactSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact210 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact211 : ¬(PrespectralSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact212 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic76 _ _ _ Shared00.fact75 Shared03.fact10 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact213 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic70 _ _ _ Shared00.fact91 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact214 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic70 _ _ _ Shared00.fact135 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact215 : ¬(Finite (sp35)) :=
  propLogic70 _ _ _ Shared00.fact92 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact216 : ¬(Countable (sp35)) :=
  propLogic70 _ _ _ Shared00.fact89 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact217 : ¬(FirstCountableTopology (sp35)) :=
  propLogic67 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact218 : ¬(SecondCountableTopology (sp35)) :=
  propLogic70 _ _ _ Shared00.fact109 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact219 : ¬(BaireSpace (sp35)) :=
  propLogic67 _ _ _ Shared02.fact175 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact220 : T0Space (sp35) :=
  propLogic76 _ _ _ Shared00.fact121 Shared03.fact36 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact221 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic67 _ _ _ fact24 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact222 : ¬(T1Space (sp55)) :=
  propLogic67 _ _ _ fact30 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact223 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic67 _ _ _ fact35 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact224 : ¬(T2Space (sp55)) :=
  propLogic67 _ _ _ fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact225 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic67 _ _ _ fact29 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact226 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic67 _ _ _ fact34 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact227 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic67 _ _ _ fact47 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact228 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic67 _ _ _ fact52 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact229 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic67 _ _ _ fact55 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact230 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic67 _ _ _ fact59 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact231 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic67 _ _ _ fact58 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact232 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic76 _ _ _ Shared02.fact500 fact45 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact233 : ¬(CompactSpace (sp55)) :=
  propLogic67 _ _ _ fact66 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact234 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic67 _ _ _ fact46 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact235 : ¬(PrespectralSpace (sp55)) :=
  propLogic67 _ _ _ fact71 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact236 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem fact237 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic76 _ _ _ Shared01.fact725 fact236 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact238 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic67 _ _ _ fact76 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact239 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic67 _ _ _ fact80 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact240 : ¬(Finite (sp55)) :=
  propLogic67 _ _ _ fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact241 : ¬(Countable (sp55)) :=
  propLogic67 _ _ _ fact51 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact242 : ¬(FirstCountableTopology (sp55)) :=
  propLogic70 _ _ _ Shared02.fact481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact243 : ¬(SecondCountableTopology (sp55)) :=
  propLogic70 _ _ _ Shared02.fact564 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact244 : ¬(BaireSpace (sp55)) :=
  propLogic67 _ _ _ fact90 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact245 : T0Space (sp55) :=
  propLogic76 _ _ _ Shared02.fact517 fact33 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact246 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic43 _ _ fact173 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition247 : Nonempty (sp52) := by
  have h522 : Nonempty TopologyByExample.RealScottSpace := condition96
  let : Nonempty TopologyByExample.RealScottSpace := h522
  have h521 : Nonempty (sp52) := inferInstance
  exact h521
private theorem fact248 : ¬(T1Space (sp30)) :=
  have _h523 : Nonempty (sp52) := condition247
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact249 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h526 : Nonempty (sp52) := condition247
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact250 : ¬(T2Space (sp30)) :=
  have _h529 : Nonempty (sp52) := condition247
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact251 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic43 _ _ fact177 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact252 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic43 _ _ fact178 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact253 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic43 _ _ fact179 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact254 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic43 _ _ fact180 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact255 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic45 _ _ fact181 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact256 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic43 _ _ fact182 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact257 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic43 _ _ fact183 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact258 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic43 _ _ fact184 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact259 : CompactSpace (sp30) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact260 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic43 _ _ fact186 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact261 : ¬(PrespectralSpace (sp30)) :=
  propLogic43 _ _ fact187 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact262 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic45 _ _ fact188 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact263 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic43 _ _ fact189 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h558 : Nonempty (sp52) := condition247
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact265 : ¬(Finite (sp30)) :=
  propLogic43 _ _ fact191 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact266 : ¬(Countable (sp30)) :=
  propLogic43 _ _ fact192 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact267 : ¬(FirstCountableTopology (sp30)) :=
  propLogic43 _ _ fact193 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact268 : ¬(SecondCountableTopology (sp30)) :=
  propLogic43 _ _ fact194 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact269 : ¬(BaireSpace (sp30)) :=
  propLogic43 _ _ fact195 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact270 : T0Space (sp30) :=
  propLogic45 _ _ fact196 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact271 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic43 _ _ fact197 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition272 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h577 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition273 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h578 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition272
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h578
  have h576 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition274 : Nonempty (sp35) := by
  have h579 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition273
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h579
  have h575 : Nonempty (sp35) := inferInstance
  exact h575
private theorem fact275 : ¬(T1Space (sp17)) :=
  have _h580 : Nonempty (sp35) := condition274
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact276 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h583 : Nonempty (sp35) := condition274
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact277 : ¬(T2Space (sp17)) :=
  have _h586 : Nonempty (sp35) := condition274
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact278 : TopologyByExample.DSpace (sp17) :=
  propLogic45 _ _ fact201 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact279 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic43 _ _ fact202 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact280 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic43 _ _ fact203 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact281 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic43 _ _ fact204 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact282 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic45 _ _ fact205 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic43 _ _ fact206 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact284 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic43 _ _ fact207 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact285 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic43 _ _ fact208 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact286 : CompactSpace (sp17) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact287 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic43 _ _ fact210 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact288 : ¬(PrespectralSpace (sp17)) :=
  propLogic43 _ _ fact211 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact289 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic45 _ _ fact212 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact290 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic43 _ _ fact213 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h615 : Nonempty (sp35) := condition274
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact292 : ¬(Finite (sp17)) :=
  propLogic43 _ _ fact215 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact293 : ¬(Countable (sp17)) :=
  propLogic43 _ _ fact216 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact294 : ¬(FirstCountableTopology (sp17)) :=
  propLogic43 _ _ fact217 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact295 : ¬(SecondCountableTopology (sp17)) :=
  propLogic43 _ _ fact218 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact296 : ¬(BaireSpace (sp17)) :=
  propLogic43 _ _ fact219 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact297 : T0Space (sp17) :=
  propLogic45 _ _ fact220 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact298 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic43 _ _ fact221 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition299 : Nonempty (sp55) := by
  have h633 : Nonempty TopologyByExample.SpecRealSpace := condition148
  let : Nonempty TopologyByExample.SpecRealSpace := h633
  have h632 : Nonempty (sp55) := inferInstance
  exact h632
private theorem fact300 : ¬(T1Space (sp34)) :=
  have _h634 : Nonempty (sp55) := condition299
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact301 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h637 : Nonempty (sp55) := condition299
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact302 : ¬(T2Space (sp34)) :=
  have _h640 : Nonempty (sp55) := condition299
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact303 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic43 _ _ fact225 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact304 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic43 _ _ fact226 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact305 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic43 _ _ fact227 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact306 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic43 _ _ fact228 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact307 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic43 _ _ fact229 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact308 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic43 _ _ fact230 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact309 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic43 _ _ fact231 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact310 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic45 _ _ fact232 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact311 : CompactSpace (sp34) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact312 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic43 _ _ fact234 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact313 : ¬(PrespectralSpace (sp34)) :=
  propLogic43 _ _ fact235 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact314 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic45 _ _ fact237 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact315 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic43 _ _ fact238 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h669 : Nonempty (sp55) := condition299
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact317 : ¬(Finite (sp34)) :=
  propLogic43 _ _ fact240 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact318 : ¬(Countable (sp34)) :=
  propLogic43 _ _ fact241 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact319 : ¬(FirstCountableTopology (sp34)) :=
  propLogic43 _ _ fact242 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact320 : ¬(SecondCountableTopology (sp34)) :=
  propLogic43 _ _ fact243 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact321 : ¬(BaireSpace (sp34)) :=
  propLogic43 _ _ fact244 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact322 : T0Space (sp34) :=
  propLogic45 _ _ fact245 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact323 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact324 : ¬(T1Space (sp27)) :=
  propLogic70 _ _ _ Shared02.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic70 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact326 : ¬(T2Space (sp27)) :=
  propLogic70 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact327 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic67 _ _ _ Shared01.fact933 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact329 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact330 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic70 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact331 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic76 _ _ _ Shared03.fact27 Shared01.fact935 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact332 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact333 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact335 : ¬(CompactSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact336 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact337 : ¬(PrespectralSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact338 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic67 _ _ _ Shared01.fact931 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact339 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact340 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic70 _ _ _ Shared02.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact341 : ¬(Finite (sp27)) :=
  propLogic70 _ _ _ Shared03.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact342 : Countable (sp27) :=
  propLogic76 _ _ _ Shared03.fact3 Shared01.fact932 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(FirstCountableTopology (sp27)) :=
  propLogic70 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact344 : ¬(SecondCountableTopology (sp27)) :=
  propLogic70 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact345 : ¬(BaireSpace (sp27)) :=
  propLogic70 _ _ _ Shared02.fact175 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact346 : T0Space (sp27) :=
  propLogic76 _ _ _ Shared03.fact36 Shared01.fact936 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact347 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact348 : ¬(T1Space (sp54)) :=
  propLogic56 _ _ _ Shared02.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic56 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact350 : ¬(T2Space (sp54)) :=
  propLogic56 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact351 : TopologyByExample.DSpace (sp54) :=
  propLogic77 _ _ _ Shared03.fact28 Shared03.fact379 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact352 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact353 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact354 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic56 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact355 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact356 : ¬(CompactSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact357 : ¬(PrespectralSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact358 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact359 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic56 _ _ _ Shared02.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact360 : ¬(Finite (sp54)) :=
  propLogic56 _ _ _ Shared03.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact361 : Countable (sp54) :=
  propLogic77 _ _ _ Shared03.fact3 Shared03.fact378 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact362 : ¬(BaireSpace (sp54)) :=
  propLogic56 _ _ _ Shared02.fact175 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact363 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic43 _ _ fact323 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition364 : Nonempty (sp27) := by
  have h767 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition122
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h767
  have h766 : Nonempty (sp27) := inferInstance
  exact h766
private theorem fact365 : ¬(T1Space (sp9)) :=
  have _h768 : Nonempty (sp27) := condition364
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact366 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h771 : Nonempty (sp27) := condition364
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact367 : ¬(T2Space (sp9)) :=
  have _h774 : Nonempty (sp27) := condition364
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact368 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic43 _ _ fact327 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact369 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic43 _ _ fact328 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact370 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic43 _ _ fact329 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact371 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic43 _ _ fact330 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact372 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic45 _ _ fact331 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact373 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic43 _ _ fact332 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact374 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic43 _ _ fact333 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact375 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic43 _ _ fact334 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact376 : CompactSpace (sp9) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact377 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic43 _ _ fact336 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact378 : ¬(PrespectralSpace (sp9)) :=
  propLogic43 _ _ fact337 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact379 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic43 _ _ fact338 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact380 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic43 _ _ fact339 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact381 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h803 : Nonempty (sp27) := condition364
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact382 : ¬(Finite (sp9)) :=
  propLogic43 _ _ fact341 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact383 : Countable (sp9) :=
  propLogic45 _ _ fact342 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact384 : ¬(FirstCountableTopology (sp9)) :=
  propLogic43 _ _ fact343 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact385 : ¬(SecondCountableTopology (sp9)) :=
  propLogic43 _ _ fact344 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact386 : ¬(BaireSpace (sp9)) :=
  propLogic43 _ _ fact345 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact387 : T0Space (sp9) :=
  propLogic45 _ _ fact346 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact388 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic43 _ _ fact347 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition389 : Nonempty (sp54) := by
  have h821 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition122
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h821
  have h820 : Nonempty (sp54) := inferInstance
  exact h820
private theorem fact390 : ¬(T1Space (sp33)) :=
  have _h822 : Nonempty (sp54) := condition389
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact391 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h825 : Nonempty (sp54) := condition389
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact392 : ¬(T2Space (sp33)) :=
  have _h828 : Nonempty (sp54) := condition389
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact393 : TopologyByExample.DSpace (sp33) :=
  propLogic45 _ _ fact351 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact394 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic43 _ _ fact352 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact395 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic43 _ _ fact353 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact396 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic43 _ _ fact354 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact397 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic45 _ _ Shared01.fact974 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact398 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic43 _ _ fact355 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact399 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic43 _ _ Shared01.fact951 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact400 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic43 _ _ Shared01.fact957 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact401 : CompactSpace (sp33) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact402 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic43 _ _ Shared01.fact968 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact403 : ¬(PrespectralSpace (sp33)) :=
  propLogic43 _ _ fact357 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact404 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic43 _ _ Shared01.fact953 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact405 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic43 _ _ fact358 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact406 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h857 : Nonempty (sp54) := condition389
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact407 : ¬(Finite (sp33)) :=
  propLogic43 _ _ fact360 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact408 : Countable (sp33) :=
  propLogic45 _ _ fact361 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact409 : ¬(FirstCountableTopology (sp33)) :=
  propLogic43 _ _ Shared01.fact965 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact410 : ¬(SecondCountableTopology (sp33)) :=
  propLogic43 _ _ Shared01.fact976 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact411 : ¬(BaireSpace (sp33)) :=
  propLogic43 _ _ fact362 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact412 : T0Space (sp33) :=
  propLogic45 _ _ Shared01.fact984 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact413 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic67 _ _ _ Shared03.fact34 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact414 : ¬(T1Space (sp65)) :=
  propLogic67 _ _ _ Shared02.fact190 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic67 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact416 : ¬(T2Space (sp65)) :=
  propLogic67 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact417 : TopologyByExample.DSpace (sp65) :=
  propLogic76 _ _ _ Shared02.fact798 Shared03.fact28 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic67 _ _ _ Shared03.fact31 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic67 _ _ _ Shared03.fact32 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact420 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic67 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact421 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic70 _ _ _ Shared01.fact662 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic67 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic67 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact424 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic67 _ _ _ Shared03.fact14 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact425 : ¬(CompactSpace (sp65)) :=
  propLogic67 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact426 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic67 _ _ _ Shared03.fact15 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact427 : ¬(PrespectralSpace (sp65)) :=
  propLogic67 _ _ _ Shared03.fact16 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact428 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic76 _ _ _ Shared01.fact645 Shared03.fact10 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic67 _ _ _ Shared03.fact25 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic67 _ _ _ Shared02.fact193 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact431 : ¬(Finite (sp65)) :=
  propLogic67 _ _ _ Shared03.fact19 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact432 : Countable (sp65) :=
  propLogic76 _ _ _ Shared02.fact785 Shared03.fact3 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact433 : ¬(FirstCountableTopology (sp65)) :=
  propLogic67 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact434 : ¬(SecondCountableTopology (sp65)) :=
  propLogic67 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact435 : ¬(BaireSpace (sp65)) :=
  propLogic67 _ _ _ Shared02.fact175 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact436 : T0Space (sp65) :=
  propLogic76 _ _ _ Shared02.fact807 Shared03.fact36 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact437 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic56 _ _ _ Shared03.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact438 : ¬(T1Space (sp53)) :=
  propLogic56 _ _ _ Shared02.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact439 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic56 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact440 : ¬(T2Space (sp53)) :=
  propLogic56 _ _ _ Shared02.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact441 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic61 _ _ _ Shared03.fact528 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact442 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic56 _ _ _ Shared03.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact443 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic56 _ _ _ Shared03.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact444 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic56 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact445 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic77 _ _ _ Shared03.fact27 Shared02.fact294 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact446 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic56 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact447 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic56 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact448 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic56 _ _ _ Shared03.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact449 : ¬(CompactSpace (sp53)) :=
  propLogic56 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact450 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic56 _ _ _ Shared03.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact451 : ¬(PrespectralSpace (sp53)) :=
  propLogic56 _ _ _ Shared03.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact452 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic77 _ _ _ Shared03.fact10 Shared02.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact453 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic56 _ _ _ Shared03.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact454 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic56 _ _ _ Shared02.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact455 : ¬(Finite (sp53)) :=
  propLogic56 _ _ _ Shared03.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact456 : Countable (sp53) :=
  propLogic77 _ _ _ Shared03.fact3 Shared03.fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact457 : ¬(FirstCountableTopology (sp53)) :=
  propLogic56 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact458 : ¬(SecondCountableTopology (sp53)) :=
  propLogic56 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact459 : ¬(BaireSpace (sp53)) :=
  propLogic56 _ _ _ Shared02.fact175 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact460 : T0Space (sp53) :=
  propLogic77 _ _ _ Shared03.fact36 Shared03.fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact461 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic43 _ _ fact413 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition462 : Nonempty ℚ := by
  have h971 : Nonempty ℚ := inferInstance
  exact h971
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition463 : Nonempty (sp65) := by
  have h972 : Nonempty ℚ := condition462
  let : Nonempty ℚ := h972
  have h970 : Nonempty (sp65) := inferInstance
  exact h970
private theorem fact464 : ¬(T1Space (sp50)) :=
  have _h973 : Nonempty (sp65) := condition463
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact465 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h976 : Nonempty (sp65) := condition463
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact466 : ¬(T2Space (sp50)) :=
  have _h979 : Nonempty (sp65) := condition463
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact467 : TopologyByExample.DSpace (sp50) :=
  propLogic45 _ _ fact417 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact468 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic43 _ _ fact418 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact469 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic43 _ _ fact419 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact470 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic43 _ _ fact420 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact471 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic43 _ _ fact421 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact472 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic43 _ _ fact422 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact473 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic43 _ _ fact423 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact474 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic43 _ _ fact424 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact475 : CompactSpace (sp50) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact476 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic43 _ _ fact426 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact477 : ¬(PrespectralSpace (sp50)) :=
  propLogic43 _ _ fact427 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact478 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic45 _ _ fact428 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact479 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic43 _ _ fact429 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact480 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1008 : Nonempty (sp65) := condition463
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact481 : ¬(Finite (sp50)) :=
  propLogic43 _ _ fact431 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact482 : Countable (sp50) :=
  propLogic45 _ _ fact432 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact483 : ¬(FirstCountableTopology (sp50)) :=
  propLogic43 _ _ fact433 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact484 : ¬(SecondCountableTopology (sp50)) :=
  propLogic43 _ _ fact434 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact485 : ¬(BaireSpace (sp50)) :=
  propLogic43 _ _ fact435 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact486 : T0Space (sp50) :=
  propLogic45 _ _ fact436 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact487 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic43 _ _ fact437 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition488 : Nonempty (sp53) := by
  have h1026 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition122
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1026
  have h1025 : Nonempty (sp53) := inferInstance
  exact h1025
private theorem fact489 : ¬(T1Space (sp32)) :=
  have _h1027 : Nonempty (sp53) := condition488
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact490 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1030 : Nonempty (sp53) := condition488
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact491 : ¬(T2Space (sp32)) :=
  have _h1033 : Nonempty (sp53) := condition488
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact492 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic43 _ _ fact441 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact493 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic43 _ _ fact442 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact494 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic43 _ _ fact443 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact495 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic43 _ _ fact444 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact496 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic45 _ _ fact445 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact497 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic43 _ _ fact446 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact498 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic43 _ _ fact447 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact499 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic43 _ _ fact448 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact500 : CompactSpace (sp32) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact501 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic43 _ _ fact450 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact502 : ¬(PrespectralSpace (sp32)) :=
  propLogic43 _ _ fact451 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact503 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic45 _ _ fact452 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact504 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic43 _ _ fact453 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact505 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1062 : Nonempty (sp53) := condition488
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact506 : ¬(Finite (sp32)) :=
  propLogic43 _ _ fact455 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact507 : Countable (sp32) :=
  propLogic45 _ _ fact456 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact508 : ¬(FirstCountableTopology (sp32)) :=
  propLogic43 _ _ fact457 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact509 : ¬(SecondCountableTopology (sp32)) :=
  propLogic43 _ _ fact458 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact510 : ¬(BaireSpace (sp32)) :=
  propLogic43 _ _ fact459 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact511 : T0Space (sp32) :=
  propLogic45 _ _ fact460 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact512 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact34 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact513 : ¬(T1Space (sp61)) :=
  have _h1079 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition122
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact514 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1082 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition122
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact515 : ¬(T2Space (sp61)) :=
  have _h1085 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition122
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact516 : TopologyByExample.DSpace (sp61) :=
  propLogic45 _ _ Shared03.fact28 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact517 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact31 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact518 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact32 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact519 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic43 _ _ Shared03.fact1 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact520 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic45 _ _ Shared03.fact27 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact521 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact6 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact522 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact5 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact523 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact14 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact524 : CompactSpace (sp61) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact525 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact15 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact526 : ¬(PrespectralSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact16 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact527 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic45 _ _ Shared03.fact10 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact528 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact25 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact529 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1114 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition122
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact530 : ¬(Finite (sp61)) :=
  propLogic43 _ _ Shared03.fact19 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact531 : Countable (sp61) :=
  propLogic45 _ _ Shared03.fact3 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact532 : ¬(FirstCountableTopology (sp61)) :=
  propLogic43 _ _ Shared03.fact0 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact533 : ¬(SecondCountableTopology (sp61)) :=
  propLogic43 _ _ Shared03.fact4 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact534 : ¬(BaireSpace (sp61)) :=
  propLogic43 _ _ Shared02.fact175 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact535 : T0Space (sp61) :=
  propLogic45 _ _ Shared03.fact36 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact536 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic67 _ _ _ fact27 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact537 : ¬(T1Space (sp43)) :=
  propLogic67 _ _ _ fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact538 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic67 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact539 : ¬(T2Space (sp43)) :=
  propLogic67 _ _ _ fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact540 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic67 _ _ _ fact41 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact541 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic67 _ _ _ fact43 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact542 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic67 _ _ _ fact48 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact543 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic70 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact544 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact136 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact545 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact121 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact546 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact123 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact547 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic76 _ _ _ Shared03.fact129 fact64 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact548 : ¬(CompactSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact125 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact549 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic67 _ _ _ fact69 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact550 : ¬(PrespectralSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact120 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact551 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic67 _ _ _ fact74 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact552 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact135 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact553 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact119 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact554 : ¬(Finite (sp43)) :=
  propLogic70 _ _ _ Shared03.fact133 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact555 : ¬(Countable (sp43)) :=
  propLogic70 _ _ _ Shared03.fact132 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact556 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic3 _ _ fact50 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact557 : FirstCountableTopology (sp59) :=
  propLogic29 _ _ _ Shared03.fact684 fact556 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact558 : FirstCountableTopology (sp43) :=
  propLogic76 _ _ _ Shared03.fact134 fact557 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact559 : ¬(SecondCountableTopology (sp43)) :=
  propLogic70 _ _ _ Shared03.fact137 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact560 : ¬(BaireSpace (sp43)) :=
  propLogic67 _ _ _ fact91 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact561 : T0Space (sp43) :=
  propLogic76 _ _ _ Shared03.fact138 fact93 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact562 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic43 _ _ fact536 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition563 : Nonempty TopologyByExample.LongRay := by
  have h1184 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition564 : Nonempty (sp43) := by
  have h1185 : Nonempty TopologyByExample.LongRay := condition563
  let : Nonempty TopologyByExample.LongRay := h1185
  have h1183 : Nonempty (sp43) := inferInstance
  exact h1183
private theorem fact565 : ¬(T1Space (sp23)) :=
  have _h1186 : Nonempty (sp43) := condition564
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact566 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h1189 : Nonempty (sp43) := condition564
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact567 : ¬(T2Space (sp23)) :=
  have _h1192 : Nonempty (sp43) := condition564
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact568 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic43 _ _ fact540 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact569 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic43 _ _ fact541 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact570 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic43 _ _ fact542 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact571 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic43 _ _ fact543 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact572 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic43 _ _ fact544 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact573 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic43 _ _ fact545 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact574 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic43 _ _ fact546 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact575 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic45 _ _ fact547 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact576 : CompactSpace (sp23) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact577 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic43 _ _ fact549 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact578 : ¬(PrespectralSpace (sp23)) :=
  propLogic43 _ _ fact550 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact579 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic43 _ _ fact551 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact580 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic43 _ _ fact552 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact581 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h1221 : Nonempty (sp43) := condition564
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact582 : ¬(Finite (sp23)) :=
  propLogic43 _ _ fact554 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact583 : ¬(Countable (sp23)) :=
  propLogic43 _ _ fact555 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact584 : FirstCountableTopology (sp23) :=
  propLogic45 _ _ fact558 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact585 : ¬(SecondCountableTopology (sp23)) :=
  propLogic43 _ _ fact559 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact586 : ¬(BaireSpace (sp23)) :=
  propLogic43 _ _ fact560 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact587 : T0Space (sp23) :=
  propLogic45 _ _ fact561 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact588 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic67 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : ¬(T1Space (sp15)) :=
  propLogic67 _ _ _ Shared01.fact426 («conditional_rule.sum-t1» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic67 _ _ _ Shared01.fact418 («conditional_rule.sum-kc-space» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : ¬(T2Space (sp15)) :=
  propLogic67 _ _ _ Shared01.fact427 («conditional_rule.sum-t2» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : TopologyByExample.DSpace (sp51) :=
  propLogic29 _ _ _ Shared02.fact160 Shared03.fact473 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact593 : TopologyByExample.DSpace (sp15) :=
  propLogic76 _ _ _ fact592 Shared01.fact413 («conditional_rule.sum-d-space» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic67 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic67 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic67 _ _ _ Shared01.fact402 («conditional_rule.sum-alexandrov» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic67 _ _ _ Shared01.fact420 («conditional_rule.sum-scott» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic67 _ _ _ Shared01.fact403 («conditional_rule.sum-b-space» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic67 _ _ _ Shared01.fact405 («conditional_rule.sum-c-space» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic29 _ _ _ Shared02.fact159 Shared03.fact468 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact601 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic76 _ _ _ fact600 Shared01.fact410 («conditional_rule.sum-core-compact» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : CompactSpace (sp51) :=
  propLogic29 _ _ _ Shared02.fact144 Shared03.fact459 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact603 : CompactSpace (sp15) :=
  propLogic76 _ _ _ fact602 Shared01.fact408 («conditional_rule.sum-compact» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : LocallyCompactSpace (sp51) :=
  propLogic29 _ _ _ Shared02.fact158 Shared03.fact467 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact605 : LocallyCompactSpace (sp15) :=
  propLogic76 _ _ _ fact604 Shared01.fact419 («conditional_rule.sum-locally-compact» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition606 : Nonempty TopologyByExample.Helly.Space := by
  have h1273 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition607 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1275 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1275
private theorem fact608 : ¬(PrespectralSpace (sp51)) :=
  have _h1274 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h1276 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic70 _ _ _ Shared02.fact157 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact609 : ¬(PrespectralSpace (sp15)) :=
  propLogic70 _ _ _ fact608 («conditional_rule.sum-compact-open-basis» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact610 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1281 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h1282 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic69 _ _ _ _ _ Shared03.fact456 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact611 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic70 _ _ _ fact610 («conditional_rule.sum-coherent» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact612 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1287 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h1288 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic67 _ _ _ Shared03.fact485 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact613 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic70 _ _ _ fact612 («conditional_rule.sum-noetherian» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact614 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic67 _ _ _ Shared01.fact429 («conditional_rule.sum-zero-dimensional» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact615 : ¬(Finite (sp15)) :=
  propLogic67 _ _ _ Shared01.fact414 («conditional_rule.sum-finite» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact616 : ¬(Countable (sp51)) :=
  have _h1297 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h1298 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic67 _ _ _ Shared03.fact470 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact617 : ¬(Countable (sp15)) :=
  propLogic70 _ _ _ fact616 («conditional_rule.sum-countable» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact618 : FirstCountableTopology (sp51) :=
  propLogic29 _ _ _ Shared02.fact163 Shared03.fact480 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact619 : FirstCountableTopology (sp15) :=
  propLogic76 _ _ _ fact618 Shared01.fact417 («conditional_rule.sum-first-countable» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact620 : ¬(SecondCountableTopology (sp51)) :=
  have _h1307 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic40 _ _ Shared02.fact161 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact621 : ¬(SecondCountableTopology (sp15)) :=
  propLogic70 _ _ _ fact620 («conditional_rule.sum-second-countable» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact622 : ¬(BaireSpace (sp15)) :=
  propLogic67 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact623 : T0Space (sp51) :=
  propLogic29 _ _ _ Shared02.fact167 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact624 : T0Space (sp15) :=
  propLogic76 _ _ _ fact623 Shared01.fact424 («conditional_rule.sum-t0» (X := (sp51)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact625 : TopologyByExample.TDSpace (sp39) :=
  propLogic81 _ _ _ Shared02.fact141 Shared00.fact682 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact626 : ¬(T1Space (sp39)) :=
  propLogic80 _ _ _ Shared00.fact685 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact627 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic80 _ _ _ Shared00.fact675 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact628 : ¬(T2Space (sp39)) :=
  propLogic80 _ _ _ Shared00.fact687 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact629 : TopologyByExample.DSpace (sp39) :=
  propLogic81 _ _ _ Shared02.fact160 Shared00.fact671 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact630 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic80 _ _ _ Shared00.fact688 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact631 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic80 _ _ _ Shared00.fact681 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact632 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic79 _ _ _ Shared02.fact140 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact633 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic79 _ _ _ Shared02.fact166 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact634 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic79 _ _ _ Shared02.fact143 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact635 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic79 _ _ _ Shared02.fact142 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact636 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic81 _ _ _ Shared02.fact159 Shared00.fact668 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact637 : CompactSpace (sp39) :=
  propLogic81 _ _ _ Shared02.fact144 Shared00.fact666 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact638 : LocallyCompactSpace (sp39) :=
  propLogic81 _ _ _ Shared02.fact158 Shared00.fact676 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact639 : ¬(PrespectralSpace (sp39)) :=
  propLogic79 _ _ _ Shared02.fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact640 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic80 _ _ _ Shared00.fact664 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact641 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic79 _ _ _ Shared02.fact165 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact642 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic79 _ _ _ Shared02.fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact643 : ¬(Finite (sp39)) :=
  propLogic79 _ _ _ Shared02.fact162 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact644 : ¬(Countable (sp39)) :=
  propLogic79 _ _ _ Shared02.fact138 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact645 : FirstCountableTopology (sp39) :=
  propLogic81 _ _ _ Shared02.fact163 Shared00.fact673 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact646 : ¬(SecondCountableTopology (sp39)) :=
  propLogic79 _ _ _ Shared02.fact161 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact647 : ¬(BaireSpace (sp39)) :=
  propLogic80 _ _ _ Shared00.fact662 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact648 : T0Space (sp39) :=
  propLogic81 _ _ _ Shared02.fact167 Shared00.fact683 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact649 : TopologyByExample.TDSpace (sp45) :=
  propLogic81 _ _ _ Shared02.fact141 Shared03.fact495 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact650 : T1Space (sp45) :=
  propLogic81 _ _ _ Shared02.fact134 Shared03.fact499 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact651 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic80 _ _ _ Shared03.fact483 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact652 : ¬(T2Space (sp45)) :=
  propLogic80 _ _ _ Shared03.fact501 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact653 : TopologyByExample.DSpace (sp45) :=
  propLogic81 _ _ _ Shared02.fact160 Shared03.fact474 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact654 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic80 _ _ _ Shared03.fact502 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact655 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic80 _ _ _ Shared03.fact492 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact656 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic79 _ _ _ Shared02.fact140 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic79 _ _ _ Shared02.fact166 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact658 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic79 _ _ _ Shared02.fact143 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact659 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic79 _ _ _ Shared02.fact142 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact660 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic81 _ _ _ Shared02.fact159 Shared03.fact469 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact661 : CompactSpace (sp45) :=
  propLogic81 _ _ _ Shared02.fact144 Shared03.fact460 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact662 : LocallyCompactSpace (sp45) :=
  propLogic81 _ _ _ Shared02.fact158 Shared03.fact484 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact663 : ¬(PrespectralSpace (sp45)) :=
  propLogic79 _ _ _ Shared02.fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact664 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic80 _ _ _ Shared03.fact457 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact665 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic79 _ _ _ Shared02.fact165 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic79 _ _ _ Shared02.fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact667 : ¬(Finite (sp45)) :=
  propLogic79 _ _ _ Shared02.fact162 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact668 : ¬(Countable (sp45)) :=
  propLogic79 _ _ _ Shared02.fact138 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact669 : FirstCountableTopology (sp45) :=
  propLogic81 _ _ _ Shared02.fact163 Shared03.fact481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact670 : ¬(SecondCountableTopology (sp45)) :=
  propLogic79 _ _ _ Shared02.fact161 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact671 : ¬(BaireSpace (sp45)) :=
  propLogic80 _ _ _ Shared03.fact454 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact672 : T0Space (sp45) :=
  propLogic81 _ _ _ Shared02.fact167 Shared03.fact498 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact673 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic67 _ _ _ fact24 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact674 : ¬(T1Space (sp63)) :=
  propLogic67 _ _ _ fact30 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact675 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic67 _ _ _ fact35 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact676 : ¬(T2Space (sp63)) :=
  propLogic67 _ _ _ fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact677 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic67 _ _ _ fact29 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact678 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic67 _ _ _ fact34 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact679 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic67 _ _ _ fact47 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact680 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic67 _ _ _ fact52 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact681 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic67 _ _ _ fact55 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact682 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic67 _ _ _ fact59 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact683 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic67 _ _ _ fact58 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact684 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact129 fact45 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact685 : ¬(CompactSpace (sp63)) :=
  propLogic67 _ _ _ fact66 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact686 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic67 _ _ _ fact46 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact687 : ¬(PrespectralSpace (sp63)) :=
  propLogic67 _ _ _ fact71 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact688 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact124 fact236 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact689 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic67 _ _ _ fact76 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact690 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic67 _ _ _ fact80 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact691 : ¬(Finite (sp63)) :=
  propLogic67 _ _ _ fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact692 : ¬(Countable (sp63)) :=
  propLogic67 _ _ _ fact51 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact693 : FirstCountableTopology (sp63) :=
  propLogic76 _ _ _ Shared03.fact134 fact556 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact694 : ¬(SecondCountableTopology (sp63)) :=
  propLogic70 _ _ _ Shared03.fact137 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact695 : ¬(BaireSpace (sp63)) :=
  propLogic67 _ _ _ fact90 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact696 : T0Space (sp63) :=
  propLogic76 _ _ _ Shared03.fact138 fact33 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact697 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic43 _ _ fact673 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition698 : Nonempty (sp63) := by
  have h1464 : Nonempty TopologyByExample.LongRay := condition563
  let : Nonempty TopologyByExample.LongRay := h1464
  have h1463 : Nonempty (sp63) := inferInstance
  exact h1463
private theorem fact699 : ¬(T1Space (sp44)) :=
  have _h1465 : Nonempty (sp63) := condition698
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact700 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1468 : Nonempty (sp63) := condition698
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact701 : ¬(T2Space (sp44)) :=
  have _h1471 : Nonempty (sp63) := condition698
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact702 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic43 _ _ fact677 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact703 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic43 _ _ fact678 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact704 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic43 _ _ fact679 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact705 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic43 _ _ fact680 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact706 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic43 _ _ fact681 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact707 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic43 _ _ fact682 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact708 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic43 _ _ fact683 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact709 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic45 _ _ fact684 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact710 : CompactSpace (sp44) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact711 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic43 _ _ fact686 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact712 : ¬(PrespectralSpace (sp44)) :=
  propLogic43 _ _ fact687 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact713 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic45 _ _ fact688 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact714 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic43 _ _ fact689 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact715 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1500 : Nonempty (sp63) := condition698
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact716 : ¬(Finite (sp44)) :=
  propLogic43 _ _ fact691 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact717 : ¬(Countable (sp44)) :=
  propLogic43 _ _ fact692 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact718 : FirstCountableTopology (sp44) :=
  propLogic45 _ _ fact693 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact719 : ¬(SecondCountableTopology (sp44)) :=
  propLogic43 _ _ fact694 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact720 : ¬(BaireSpace (sp44)) :=
  propLogic43 _ _ fact695 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact721 : T0Space (sp44) :=
  propLogic45 _ _ fact696 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact722 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic80 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact723 : ¬(T1Space (sp46)) :=
  propLogic80 _ _ _ Shared01.fact426 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic80 _ _ _ Shared01.fact418 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact725 : ¬(T2Space (sp46)) :=
  propLogic80 _ _ _ Shared01.fact427 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : TopologyByExample.DSpace (sp46) :=
  propLogic81 _ _ _ Shared02.fact160 Shared01.fact413 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact727 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic80 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact728 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic80 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact729 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic79 _ _ _ Shared02.fact140 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact730 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic79 _ _ _ Shared02.fact166 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact731 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic79 _ _ _ Shared02.fact143 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact732 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic79 _ _ _ Shared02.fact142 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact733 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic81 _ _ _ Shared02.fact159 Shared01.fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact734 : CompactSpace (sp46) :=
  propLogic81 _ _ _ Shared02.fact144 Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact735 : LocallyCompactSpace (sp46) :=
  propLogic81 _ _ _ Shared02.fact158 Shared01.fact419 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact736 : ¬(PrespectralSpace (sp46)) :=
  propLogic79 _ _ _ Shared02.fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact737 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic81 _ _ _ Shared02.fact150 Shared01.fact407 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact738 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic79 _ _ _ Shared02.fact165 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact739 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic79 _ _ _ Shared02.fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact740 : ¬(Finite (sp46)) :=
  propLogic79 _ _ _ Shared02.fact162 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact741 : ¬(Countable (sp46)) :=
  propLogic79 _ _ _ Shared02.fact138 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact742 : FirstCountableTopology (sp46) :=
  propLogic81 _ _ _ Shared02.fact163 Shared01.fact417 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(SecondCountableTopology (sp46)) :=
  propLogic79 _ _ _ Shared02.fact161 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : ¬(BaireSpace (sp46)) :=
  propLogic80 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : T0Space (sp46) :=
  propLogic81 _ _ _ Shared02.fact167 Shared01.fact424 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : TopologyByExample.TDSpace (sp64) :=
  propLogic76 _ _ _ Shared02.fact141 Shared03.fact493 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : T1Space (sp64) :=
  propLogic76 _ _ _ Shared02.fact134 Shared03.fact450 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic67 _ _ _ Shared02.fact559 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : ¬(T2Space (sp64)) :=
  propLogic67 _ _ _ Shared02.fact571 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : TopologyByExample.DSpace (sp64) :=
  propLogic76 _ _ _ Shared02.fact160 Shared03.fact472 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact490 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact491 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact753 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic67 _ _ _ Shared03.fact507 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact754 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact533 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact511 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact510 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic76 _ _ _ Shared02.fact159 Shared03.fact466 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : CompactSpace (sp64) :=
  propLogic76 _ _ _ Shared02.fact144 Shared03.fact458 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : LocallyCompactSpace (sp64) :=
  propLogic76 _ _ _ Shared02.fact158 Shared03.fact465 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : ¬(PrespectralSpace (sp64)) :=
  propLogic70 _ _ _ Shared02.fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic76 _ _ _ Shared02.fact150 Shared01.fact67 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic70 _ _ _ Shared02.fact165 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic67 _ _ _ Shared02.fact575 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(Finite (sp64)) :=
  propLogic67 _ _ _ Shared02.fact556 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : ¬(Countable (sp64)) :=
  propLogic70 _ _ _ Shared02.fact138 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : FirstCountableTopology (sp64) :=
  propLogic76 _ _ _ Shared02.fact163 Shared03.fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : ¬(SecondCountableTopology (sp64)) :=
  propLogic70 _ _ _ Shared02.fact161 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : ¬(BaireSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact453 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : T0Space (sp64) :=
  propLogic76 _ _ _ Shared02.fact167 Shared03.fact496 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : SecondCountableTopology (sp59) :=
  propLogic29 _ _ _ Shared03.fact683 fact50 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact771 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic43 _ _ fact27 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition772 : Nonempty (sp59) := by
  have h1616 : Nonempty TopologyByExample.Telophase := condition25
  let : Nonempty TopologyByExample.Telophase := h1616
  have h1617 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1617
  have h1615 : Nonempty (sp59) := inferInstance
  exact h1615
private theorem fact773 : ¬(T1Space (sp41)) :=
  have _h1618 : Nonempty (sp59) := condition772
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact774 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1621 : Nonempty (sp59) := condition772
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact775 : ¬(T2Space (sp41)) :=
  have _h1624 : Nonempty (sp59) := condition772
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact776 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic43 _ _ fact41 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact777 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic43 _ _ fact43 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact778 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic43 _ _ fact48 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact779 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic43 _ _ fact53 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact780 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic43 _ _ fact56 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact781 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic43 _ _ fact60 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact782 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic43 _ _ fact62 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact783 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic45 _ _ fact64 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact784 : CompactSpace (sp41) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact785 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic43 _ _ fact69 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact786 : ¬(PrespectralSpace (sp41)) :=
  propLogic43 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact787 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic43 _ _ fact74 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact788 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic43 _ _ fact77 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact789 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1653 : Nonempty (sp59) := condition772
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact790 : ¬(Finite (sp41)) :=
  propLogic43 _ _ fact84 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact791 : ¬(Countable (sp41)) :=
  propLogic43 _ _ fact86 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact792 : FirstCountableTopology (sp41) :=
  propLogic45 _ _ fact557 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact793 : SecondCountableTopology (sp41) :=
  propLogic45 _ _ fact770 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact794 : ¬(BaireSpace (sp41)) :=
  propLogic43 _ _ fact91 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact795 : T0Space (sp41) :=
  propLogic45 _ _ fact93 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact796 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic43 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact797 : ¬(T1Space (sp60)) :=
  have _h1670 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact798 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1673 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact799 : ¬(T2Space (sp60)) :=
  have _h1676 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact800 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic43 _ _ fact29 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact801 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic43 _ _ fact34 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact802 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic43 _ _ fact47 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact803 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic43 _ _ fact52 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact804 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic43 _ _ fact55 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact805 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic43 _ _ fact59 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact806 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic43 _ _ fact58 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact807 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic45 _ _ fact45 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact808 : CompactSpace (sp60) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact809 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic43 _ _ fact46 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact810 : ¬(PrespectralSpace (sp60)) :=
  propLogic43 _ _ fact71 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact811 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic45 _ _ fact236 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact812 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic43 _ _ fact76 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact813 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1705 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact814 : ¬(Finite (sp60)) :=
  propLogic43 _ _ fact83 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact815 : ¬(Countable (sp60)) :=
  propLogic43 _ _ fact51 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact816 : FirstCountableTopology (sp60) :=
  propLogic45 _ _ fact556 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact817 : SecondCountableTopology (sp60) :=
  propLogic45 _ _ fact50 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact818 : ¬(BaireSpace (sp60)) :=
  propLogic43 _ _ fact90 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact819 : T0Space (sp60) :=
  propLogic45 _ _ fact33 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact820 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic43 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact821 : ¬(T1Space (sp18)) :=
  have _h1722 : Nonempty (sp42) := condition123
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact822 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1725 : Nonempty (sp42) := condition123
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact823 : ¬(T2Space (sp18)) :=
  have _h1728 : Nonempty (sp42) := condition123
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact824 : TopologyByExample.DSpace (sp18) :=
  propLogic45 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact825 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic43 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact826 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic43 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact827 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic95 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact828 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic115 _ _ _ fact8 fact4 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact829 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic43 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact830 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic43 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact831 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic43 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact832 : ¬(CompactSpace (sp18)) :=
  propLogic43 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact833 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic43 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact834 : ¬(PrespectralSpace (sp18)) :=
  propLogic43 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact835 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic43 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact836 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic43 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact837 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1757 : Nonempty (sp42) := condition123
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact838 : ¬(Finite (sp18)) :=
  propLogic43 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact839 : ¬(Countable (sp18)) :=
  propLogic43 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact840 : ¬(FirstCountableTopology (sp18)) :=
  propLogic43 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact841 : ¬(SecondCountableTopology (sp18)) :=
  propLogic43 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact842 : BaireSpace (sp18) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact843 : T0Space (sp18) :=
  propLogic45 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact844 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic43 _ _ fact28 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact845 : ¬(T1Space (sp10)) :=
  have _h1774 : Nonempty (sp31) := condition149
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1777 : Nonempty (sp31) := condition149
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact847 : ¬(T2Space (sp10)) :=
  have _h1780 : Nonempty (sp31) := condition149
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact848 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic43 _ _ fact42 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact849 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic43 _ _ fact44 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact850 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic43 _ _ fact49 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact851 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic95 _ _ fact54 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact852 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic96 _ _ _ fact57 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact853 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic43 _ _ fact61 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact854 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic43 _ _ fact63 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact855 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic45 _ _ fact65 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact856 : ¬(CompactSpace (sp10)) :=
  propLogic43 _ _ fact68 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact857 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic43 _ _ fact70 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact858 : ¬(PrespectralSpace (sp10)) :=
  propLogic43 _ _ fact73 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact859 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic43 _ _ fact75 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact860 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic43 _ _ fact78 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact861 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1809 : Nonempty (sp31) := condition149
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact862 : ¬(Finite (sp10)) :=
  propLogic43 _ _ fact85 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact863 : ¬(Countable (sp10)) :=
  propLogic43 _ _ fact87 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact864 : ¬(FirstCountableTopology (sp10)) :=
  propLogic43 _ _ fact88 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact865 : ¬(SecondCountableTopology (sp10)) :=
  propLogic43 _ _ fact89 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact866 : BaireSpace (sp10) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact867 : T0Space (sp10) :=
  propLogic45 _ _ fact94 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact868 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic38 _ _ fact121 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact869 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact868 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact870 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic38 _ _ fact138 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic1 _ _ fact870 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact872 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact873 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h1836 : Nonempty (sp42) := condition123
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp42)))
private theorem fact874 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic40 _ _ fact873 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact875 : ¬(T2Space (sp4)) :=
  propLogic19 _ _ _ fact872 fact874 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact876 : TopologyByExample.DSpace (sp4) :=
  propLogic37 _ _ fact127 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact877 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic38 _ _ fact128 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact878 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic38 _ _ fact129 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact879 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic40 _ _ fact130 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact880 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic93 _ _ _ fact131 fact127 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact881 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic38 _ _ fact132 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact882 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic38 _ _ fact133 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact883 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic38 _ _ fact134 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact884 : CompactSpace (sp4) :=
  propLogic37 _ _ fact135 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact885 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic38 _ _ fact136 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact886 : ¬(PrespectralSpace (sp4)) :=
  propLogic38 _ _ fact137 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact887 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic38 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact888 : LocallyPathConnectedSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp21)))
private theorem fact889 : LocallyConnectedSpace (sp4) :=
  propLogic3 _ _ fact888 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp4)))
private theorem fact890 : CountablyCompactSpace (sp21) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp42)))
private theorem fact891 : CountablyCompactSpace (sp4) :=
  propLogic37 _ _ fact890 («conditional_rule.closed-extension-countably-compact» (X := (sp21)))
private theorem fact892 : ¬(FirstCountableTopology (sp4)) :=
  propLogic38 _ _ fact143 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact893 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic11 _ _ _ fact891 fact892 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp4)))
private theorem fact894 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic11 _ _ _ fact889 fact893 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp4)))
private theorem fact895 : ¬(Finite (sp4)) :=
  propLogic38 _ _ fact141 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact896 : ¬(Countable (sp4)) :=
  propLogic38 _ _ fact142 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact897 : ¬(SecondCountableTopology (sp4)) :=
  propLogic38 _ _ fact144 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact898 : BaireSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact899 : T0Space (sp4) :=
  propLogic37 _ _ fact146 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact900 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic38 _ _ fact147 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact901 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic38 _ _ fact153 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact902 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact901 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact903 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic38 _ _ fact164 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact905 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact906 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h1903 : Nonempty (sp31) := condition149
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp31)))
private theorem fact907 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic40 _ _ fact906 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact908 : ¬(T2Space (sp1)) :=
  propLogic19 _ _ _ fact905 fact907 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact909 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic38 _ _ fact154 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact910 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic38 _ _ fact155 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact911 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic40 _ _ fact156 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact912 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact157 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact913 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic38 _ _ fact158 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact914 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic38 _ _ fact159 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact915 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic37 _ _ fact160 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact916 : CompactSpace (sp1) :=
  propLogic37 _ _ fact161 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact917 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic38 _ _ fact162 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact918 : ¬(PrespectralSpace (sp1)) :=
  propLogic38 _ _ fact163 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact919 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic38 _ _ fact165 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact920 : LocallyPathConnectedSpace (sp1) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact921 : LocallyConnectedSpace (sp1) :=
  propLogic3 _ _ fact920 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact922 : CountablyCompactSpace (sp14) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp31)))
private theorem fact923 : CountablyCompactSpace (sp1) :=
  propLogic37 _ _ fact922 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact924 : ¬(FirstCountableTopology (sp1)) :=
  propLogic38 _ _ fact169 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact925 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic11 _ _ _ fact923 fact924 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact926 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic11 _ _ _ fact921 fact925 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact927 : ¬(Finite (sp1)) :=
  propLogic38 _ _ fact167 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact928 : ¬(Countable (sp1)) :=
  propLogic38 _ _ fact168 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact929 : ¬(SecondCountableTopology (sp1)) :=
  propLogic38 _ _ fact170 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact930 : BaireSpace (sp1) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact931 : T0Space (sp1) :=
  propLogic37 _ _ fact172 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact932 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic43 _ _ fact197 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact933 : ¬(T1Space (sp13)) :=
  have _h1956 : Nonempty (sp35) := condition274
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact934 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1959 : Nonempty (sp35) := condition274
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact935 : ¬(T2Space (sp13)) :=
  have _h1962 : Nonempty (sp35) := condition274
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact936 : TopologyByExample.DSpace (sp13) :=
  propLogic45 _ _ fact201 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact937 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic43 _ _ fact202 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact938 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic43 _ _ fact203 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact939 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic95 _ _ fact204 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact940 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic115 _ _ _ fact205 fact201 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact941 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic43 _ _ fact206 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact942 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic43 _ _ fact207 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact943 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic43 _ _ fact208 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact944 : ¬(CompactSpace (sp13)) :=
  propLogic43 _ _ fact209 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact945 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic43 _ _ fact210 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact946 : ¬(PrespectralSpace (sp13)) :=
  propLogic43 _ _ fact211 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact947 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic45 _ _ fact212 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact948 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic43 _ _ fact213 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact949 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1991 : Nonempty (sp35) := condition274
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact950 : ¬(Finite (sp13)) :=
  propLogic43 _ _ fact215 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact951 : ¬(Countable (sp13)) :=
  propLogic43 _ _ fact216 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact952 : ¬(FirstCountableTopology (sp13)) :=
  propLogic43 _ _ fact217 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact953 : ¬(SecondCountableTopology (sp13)) :=
  propLogic43 _ _ fact218 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact954 : BaireSpace (sp13) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact955 : T0Space (sp13) :=
  propLogic45 _ _ fact220 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact956 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic43 _ _ fact221 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact957 : ¬(T1Space (sp29)) :=
  have _h2008 : Nonempty (sp55) := condition299
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact958 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h2011 : Nonempty (sp55) := condition299
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact959 : ¬(T2Space (sp29)) :=
  have _h2014 : Nonempty (sp55) := condition299
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact960 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic43 _ _ fact225 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact961 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic43 _ _ fact226 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact962 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic43 _ _ fact227 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact963 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic95 _ _ fact228 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact964 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic96 _ _ _ fact229 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact965 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic43 _ _ fact230 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact966 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic43 _ _ fact231 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact967 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic45 _ _ fact232 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact968 : ¬(CompactSpace (sp29)) :=
  propLogic43 _ _ fact233 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact969 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic43 _ _ fact234 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact970 : ¬(PrespectralSpace (sp29)) :=
  propLogic43 _ _ fact235 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact971 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic45 _ _ fact237 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact972 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic43 _ _ fact238 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact973 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h2043 : Nonempty (sp55) := condition299
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact974 : ¬(Finite (sp29)) :=
  propLogic43 _ _ fact240 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact975 : ¬(Countable (sp29)) :=
  propLogic43 _ _ fact241 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact976 : ¬(FirstCountableTopology (sp29)) :=
  propLogic43 _ _ fact242 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact977 : ¬(SecondCountableTopology (sp29)) :=
  propLogic43 _ _ fact243 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact978 : BaireSpace (sp29) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact979 : T0Space (sp29) :=
  propLogic45 _ _ fact245 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact980 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic38 _ _ fact271 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact981 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact982 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic38 _ _ fact279 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact983 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic0 _ _ fact982 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact984 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact985 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h2070 : Nonempty (sp35) := condition274
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp35)))
private theorem fact986 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic40 _ _ fact985 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact987 : ¬(T2Space (sp3)) :=
  propLogic19 _ _ _ fact984 fact986 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact988 : TopologyByExample.DSpace (sp3) :=
  propLogic37 _ _ fact278 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact989 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic38 _ _ fact280 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic40 _ _ fact281 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact991 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic93 _ _ _ fact282 fact278 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact992 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic38 _ _ fact283 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact993 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic38 _ _ fact284 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact994 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic38 _ _ fact285 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact995 : CompactSpace (sp3) :=
  propLogic37 _ _ fact286 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact996 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic38 _ _ fact287 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact997 : ¬(PrespectralSpace (sp3)) :=
  propLogic38 _ _ fact288 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact998 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic37 _ _ fact289 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic38 _ _ fact290 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1000 : LocallyPathConnectedSpace (sp3) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp17)))
private theorem fact1001 : LocallyConnectedSpace (sp3) :=
  propLogic3 _ _ fact1000 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact1002 : CountablyCompactSpace (sp17) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp35)))
private theorem fact1003 : CountablyCompactSpace (sp3) :=
  propLogic37 _ _ fact1002 («conditional_rule.closed-extension-countably-compact» (X := (sp17)))
private theorem fact1004 : ¬(FirstCountableTopology (sp3)) :=
  propLogic38 _ _ fact294 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1005 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic11 _ _ _ fact1003 fact1004 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic11 _ _ _ fact1001 fact1005 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1007 : ¬(Finite (sp3)) :=
  propLogic38 _ _ fact292 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1008 : ¬(Countable (sp3)) :=
  propLogic38 _ _ fact293 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1009 : ¬(SecondCountableTopology (sp3)) :=
  propLogic38 _ _ fact295 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1010 : BaireSpace (sp3) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1011 : T0Space (sp3) :=
  propLogic37 _ _ fact297 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1012 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic38 _ _ fact298 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1013 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic38 _ _ fact303 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1014 : ¬(T1Space (sp12)) :=
  propLogic1 _ _ fact1013 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1015 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic38 _ _ fact304 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1016 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic0 _ _ fact1015 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp12)))
private theorem fact1017 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp34)))
private theorem fact1018 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp34)) :=
  have _h2137 : Nonempty (sp55) := condition299
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp55)))
private theorem fact1019 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic40 _ _ fact1018 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp34)))
private theorem fact1020 : ¬(T2Space (sp12)) :=
  propLogic19 _ _ _ fact1017 fact1019 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1021 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic38 _ _ fact305 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic40 _ _ fact306 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact307 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic38 _ _ fact308 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic38 _ _ fact309 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1026 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic37 _ _ fact310 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1027 : CompactSpace (sp12) :=
  propLogic37 _ _ fact311 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1028 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic38 _ _ fact312 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1029 : ¬(PrespectralSpace (sp12)) :=
  propLogic38 _ _ fact313 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1030 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic37 _ _ fact314 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1031 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic38 _ _ fact315 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1032 : LocallyPathConnectedSpace (sp12) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp34)))
private theorem fact1033 : LocallyConnectedSpace (sp12) :=
  propLogic3 _ _ fact1032 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1034 : CountablyCompactSpace (sp34) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp55)))
private theorem fact1035 : CountablyCompactSpace (sp12) :=
  propLogic37 _ _ fact1034 («conditional_rule.closed-extension-countably-compact» (X := (sp34)))
private theorem fact1036 : ¬(FirstCountableTopology (sp12)) :=
  propLogic38 _ _ fact319 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1037 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic11 _ _ _ fact1035 fact1036 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1038 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic11 _ _ _ fact1033 fact1037 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1039 : ¬(Finite (sp12)) :=
  propLogic38 _ _ fact317 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1040 : ¬(Countable (sp12)) :=
  propLogic38 _ _ fact318 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1041 : ¬(SecondCountableTopology (sp12)) :=
  propLogic38 _ _ fact320 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1042 : BaireSpace (sp12) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1043 : T0Space (sp12) :=
  propLogic37 _ _ fact322 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1044 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact35 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1045 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic80 _ _ _ fact1044 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1046 : ¬(T1Space (sp6)) :=
  propLogic79 _ _ _ Shared03.fact393 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1047 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic79 _ _ _ Shared03.fact383 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1048 : ¬(T2Space (sp6)) :=
  propLogic79 _ _ _ Shared03.fact394 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1049 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic70 _ _ _ Shared03.fact812 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1050 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic80 _ _ _ fact1049 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1051 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact40 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1052 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic80 _ _ _ fact1051 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1053 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact33 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1054 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic80 _ _ _ fact1053 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1055 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic67 _ _ _ Shared03.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1056 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic80 _ _ _ fact1055 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1057 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact853 Shared03.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1058 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact388 fact1057 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1059 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact7 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1060 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic80 _ _ _ fact1059 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1061 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact9 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1062 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic80 _ _ _ fact1061 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1063 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1064 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic80 _ _ _ fact1063 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1065 : ¬(CompactSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact13 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1066 : ¬(CompactSpace (sp6)) :=
  propLogic80 _ _ _ fact1065 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1067 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact24 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1068 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic80 _ _ _ fact1067 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1069 : ¬(PrespectralSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact17 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1070 : ¬(PrespectralSpace (sp6)) :=
  propLogic80 _ _ _ fact1069 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1071 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic79 _ _ _ Shared03.fact372 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1072 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic79 _ _ _ Shared03.fact385 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1073 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic79 _ _ _ Shared03.fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1074 : ¬(Finite (sp6)) :=
  propLogic79 _ _ _ Shared03.fact380 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1075 : Countable (sp57) :=
  propLogic37 _ _ Shared03.fact3 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1076 : Countable (sp25) :=
  propLogic76 _ _ _ Shared03.fact810 fact1075 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1077 : Countable (sp6) :=
  propLogic81 _ _ _ Shared03.fact378 fact1076 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1078 : ¬(FirstCountableTopology (sp25)) :=
  propLogic67 _ _ _ Shared03.fact21 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1079 : ¬(FirstCountableTopology (sp6)) :=
  propLogic80 _ _ _ fact1078 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1080 : ¬(SecondCountableTopology (sp25)) :=
  propLogic67 _ _ _ Shared03.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1081 : ¬(SecondCountableTopology (sp6)) :=
  propLogic80 _ _ _ fact1080 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1082 : BaireSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact804 Shared03.fact8 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1083 : BaireSpace (sp6) :=
  propLogic81 _ _ _ Shared03.fact370 fact1082 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1084 : T0Space (sp25) :=
  propLogic76 _ _ _ Shared03.fact822 Shared03.fact37 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1085 : T0Space (sp6) :=
  propLogic81 _ _ _ Shared03.fact391 fact1084 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp25)))
private theorem fact1086 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic43 _ _ fact347 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1087 : ¬(T1Space (sp28)) :=
  have _h2274 : Nonempty (sp54) := condition389
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2277 : Nonempty (sp54) := condition389
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1089 : ¬(T2Space (sp28)) :=
  have _h2280 : Nonempty (sp54) := condition389
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1090 : TopologyByExample.DSpace (sp28) :=
  propLogic45 _ _ fact351 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1091 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic43 _ _ fact352 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1092 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic43 _ _ fact353 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1093 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic95 _ _ fact354 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1094 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic115 _ _ _ Shared01.fact974 fact351 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic43 _ _ fact355 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1096 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic43 _ _ Shared01.fact951 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1097 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic43 _ _ Shared01.fact957 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1098 : ¬(CompactSpace (sp28)) :=
  propLogic43 _ _ fact356 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1099 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic43 _ _ Shared01.fact968 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1100 : ¬(PrespectralSpace (sp28)) :=
  propLogic43 _ _ fact357 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1101 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic43 _ _ Shared01.fact953 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1102 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic43 _ _ fact358 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1103 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2309 : Nonempty (sp54) := condition389
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1104 : ¬(Finite (sp28)) :=
  propLogic43 _ _ fact360 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1105 : Countable (sp28) :=
  propLogic45 _ _ fact361 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1106 : ¬(FirstCountableTopology (sp28)) :=
  propLogic43 _ _ Shared01.fact965 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1107 : ¬(SecondCountableTopology (sp28)) :=
  propLogic43 _ _ Shared01.fact976 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1108 : BaireSpace (sp28) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1109 : T0Space (sp28) :=
  propLogic45 _ _ Shared01.fact984 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1110 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic43 _ _ fact1045 («conditional_rule.open-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1111 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2327 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1112 : Nonempty (sp6) := by
  have h2328 : Nonempty TopologyByExample.PosetTwoZeros := condition1111
  let : Nonempty TopologyByExample.PosetTwoZeros := h2328
  have h2326 : Nonempty (sp6) := inferInstance
  exact h2326
private theorem fact1113 : ¬(T1Space (sp0)) :=
  have _h2329 : Nonempty (sp6) := condition1112
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp6)))
private theorem fact1114 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2332 : Nonempty (sp6) := condition1112
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp6)))
private theorem fact1115 : ¬(T2Space (sp0)) :=
  have _h2335 : Nonempty (sp6) := condition1112
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp6)))
private theorem fact1116 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic43 _ _ fact1050 («conditional_rule.open-extension-d-space» (X := (sp6)))
private theorem fact1117 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic43 _ _ fact1052 («conditional_rule.open-extension-well-filtered» (X := (sp6)))
private theorem fact1118 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic43 _ _ fact1054 («conditional_rule.open-extension-sober» (X := (sp6)))
private theorem fact1119 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic43 _ _ fact1056 («conditional_rule.open-extension-alexandrov» (X := (sp6)))
private theorem fact1120 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic45 _ _ fact1058 («conditional_rule.open-extension-scott» (X := (sp6)))
private theorem fact1121 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic43 _ _ fact1060 («conditional_rule.open-extension-b-space» (X := (sp6)))
private theorem fact1122 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic43 _ _ fact1062 («conditional_rule.open-extension-c-space» (X := (sp6)))
private theorem fact1123 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic43 _ _ fact1064 («conditional_rule.open-extension-core-compact» (X := (sp6)))
private theorem fact1124 : CompactSpace (sp0) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp6)))
private theorem fact1125 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic43 _ _ fact1068 («conditional_rule.open-extension-locally-compact» (X := (sp6)))
private theorem fact1126 : ¬(PrespectralSpace (sp0)) :=
  propLogic43 _ _ fact1070 («conditional_rule.open-extension-compact-open-basis» (X := (sp6)))
private theorem fact1127 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic43 _ _ fact1071 («conditional_rule.open-extension-coherent» (X := (sp6)))
private theorem fact1128 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic43 _ _ fact1072 («conditional_rule.open-extension-noetherian» (X := (sp6)))
private theorem fact1129 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2364 : Nonempty (sp6) := condition1112
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1130 : ¬(Finite (sp0)) :=
  propLogic43 _ _ fact1074 («conditional_rule.open-extension-finite» (X := (sp6)))
private theorem fact1131 : Countable (sp0) :=
  propLogic45 _ _ fact1077 («conditional_rule.open-extension-countable» (X := (sp6)))
private theorem fact1132 : ¬(FirstCountableTopology (sp0)) :=
  propLogic43 _ _ fact1079 («conditional_rule.open-extension-first-countable» (X := (sp6)))
private theorem fact1133 : ¬(SecondCountableTopology (sp0)) :=
  propLogic43 _ _ fact1081 («conditional_rule.open-extension-second-countable» (X := (sp6)))
private theorem fact1134 : BaireSpace (sp0) :=
  propLogic45 _ _ fact1083 («conditional_rule.open-extension-baire» (X := (sp6)))
private theorem fact1135 : T0Space (sp0) :=
  propLogic45 _ _ fact1085 («conditional_rule.open-extension-t0» (X := (sp6)))
private theorem fact1136 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic38 _ _ fact388 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1137 : ¬(T1Space (sp11)) :=
  propLogic1 _ _ fact1136 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1138 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic38 _ _ fact404 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1139 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic1 _ _ fact1138 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1140 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1141 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have _h2391 : Nonempty (sp54) := condition389
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp54)))
private theorem fact1142 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic40 _ _ fact1141 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1143 : ¬(T2Space (sp11)) :=
  propLogic19 _ _ _ fact1140 fact1142 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1144 : TopologyByExample.DSpace (sp11) :=
  propLogic37 _ _ fact393 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1145 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic38 _ _ fact394 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1146 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic38 _ _ fact395 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1147 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic40 _ _ fact396 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1148 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic93 _ _ _ fact397 fact393 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1149 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic38 _ _ fact398 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1150 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic38 _ _ fact399 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1151 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic38 _ _ fact400 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1152 : CompactSpace (sp11) :=
  propLogic37 _ _ fact401 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1153 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic38 _ _ fact402 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1154 : ¬(PrespectralSpace (sp11)) :=
  propLogic38 _ _ fact403 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1155 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic38 _ _ fact405 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1156 : LocallyPathConnectedSpace (sp11) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact1157 : LocallyConnectedSpace (sp11) :=
  propLogic3 _ _ fact1156 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1158 : CountablyCompactSpace (sp33) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp54)))
private theorem fact1159 : CountablyCompactSpace (sp11) :=
  propLogic37 _ _ fact1158 («conditional_rule.closed-extension-countably-compact» (X := (sp33)))
private theorem fact1160 : ¬(FirstCountableTopology (sp11)) :=
  propLogic38 _ _ fact409 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1161 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic11 _ _ _ fact1159 fact1160 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1162 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic11 _ _ _ fact1157 fact1161 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1163 : ¬(Finite (sp11)) :=
  propLogic38 _ _ fact407 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1164 : Countable (sp11) :=
  propLogic37 _ _ fact408 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1165 : ¬(SecondCountableTopology (sp11)) :=
  propLogic38 _ _ fact410 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1166 : BaireSpace (sp11) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1167 : T0Space (sp11) :=
  propLogic37 _ _ fact412 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1168 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic43 _ _ fact413 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1169 : ¬(T1Space (sp49)) :=
  have _h2446 : Nonempty (sp65) := condition463
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1170 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2449 : Nonempty (sp65) := condition463
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1171 : ¬(T2Space (sp49)) :=
  have _h2452 : Nonempty (sp65) := condition463
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1172 : TopologyByExample.DSpace (sp49) :=
  propLogic45 _ _ fact417 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1173 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic43 _ _ fact418 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1174 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic43 _ _ fact419 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1175 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic95 _ _ fact420 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1176 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic96 _ _ _ fact421 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1177 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic43 _ _ fact422 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1178 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic43 _ _ fact423 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1179 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic43 _ _ fact424 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1180 : ¬(CompactSpace (sp49)) :=
  propLogic43 _ _ fact425 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1181 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic43 _ _ fact426 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1182 : ¬(PrespectralSpace (sp49)) :=
  propLogic43 _ _ fact427 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1183 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic45 _ _ fact428 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic43 _ _ fact429 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1185 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2481 : Nonempty (sp65) := condition463
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1186 : ¬(Finite (sp49)) :=
  propLogic43 _ _ fact431 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1187 : Countable (sp49) :=
  propLogic45 _ _ fact432 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1188 : ¬(FirstCountableTopology (sp49)) :=
  propLogic43 _ _ fact433 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1189 : ¬(SecondCountableTopology (sp49)) :=
  propLogic43 _ _ fact434 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1190 : BaireSpace (sp49) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1191 : T0Space (sp49) :=
  propLogic45 _ _ fact436 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1192 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1193 : T2Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1192 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1194 : T1Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1193 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1195 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1194 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1196 : TopologyByExample.TDSpace (sp62) :=
  propLogic77 _ _ _ Shared00.fact27 fact1195 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1197 : T1Space (sp62) :=
  propLogic77 _ _ _ Shared00.fact23 fact1194 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1198 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1193 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1199 : TopologyByExample.KCSpace (sp62) :=
  propLogic77 _ _ _ Shared00.fact13 fact1198 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1200 : T2Space (sp62) :=
  propLogic77 _ _ _ Shared00.fact12 fact1193 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1201 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1194 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1202 : TopologyByExample.DSpace (sp62) :=
  propLogic77 _ _ _ Shared00.fact24 fact1201 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1203 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1198 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1204 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic77 _ _ _ Shared00.fact29 fact1203 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1205 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1193 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1206 : TopologyByExample.SoberSpace (sp62) :=
  propLogic77 _ _ _ Shared00.fact21 fact1205 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1207 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic56 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1208 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic56 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1209 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic56 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1210 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic56 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1211 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1212 : ¬(CompactSpace (sp62)) :=
  propLogic56 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1213 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic56 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1214 : ¬(PrespectralSpace (sp62)) :=
  propLogic56 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1215 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1198 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1216 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic77 _ _ _ Shared00.fact14 fact1215 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1217 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic56 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1218 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1219 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1218 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1220 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1219 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1221 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1220 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic61 _ _ _ fact1221 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1223 : ¬(Finite (sp62)) :=
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1224 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1225 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1226 : Countable TopologyByExample.IrregularLattice :=
  propLogic29 _ _ _ fact1224 fact1225 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1227 : Countable (sp62) :=
  propLogic77 _ _ _ Shared00.fact3 fact1226 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1228 : ¬(FirstCountableTopology (sp62)) :=
  propLogic56 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1229 : ¬(SecondCountableTopology (sp62)) :=
  propLogic56 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1230 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1225 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1231 : BaireSpace (sp62) :=
  propLogic77 _ _ _ Shared00.fact8 fact1230 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1232 : T0Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1225 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1233 : T0Space (sp62) :=
  propLogic77 _ _ _ Shared00.fact10 fact1232 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1234 : ¬(T1Space (sp25)) :=
  propLogic67 _ _ _ Shared03.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1235 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1236 : ¬(T2Space (sp25)) :=
  propLogic67 _ _ _ Shared03.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1237 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact808 Shared03.fact11 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1238 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1239 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic67 _ _ _ Shared03.fact41 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1240 : ¬(Finite (sp25)) :=
  propLogic67 _ _ _ Shared03.fact20 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1241 : TopologyByExample.DSpace (sp57) :=
  propLogic37 _ _ Shared03.fact28 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1242 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic38 _ _ fact461 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1243 : ¬(T1Space (sp26)) :=
  propLogic1 _ _ fact1242 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp26)))
private theorem fact1244 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic38 _ _ fact468 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1245 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic0 _ _ fact1244 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp26)))
private theorem fact1246 : TopologyByExample.PathPreconnectedSpace (sp26) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp50)))
private theorem fact1247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp50)) :=
  have _h2600 : Nonempty (sp65) := condition463
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1248 : ¬(TopologyByExample.ArcConnectedSpace (sp26)) :=
  propLogic40 _ _ fact1247 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp50)))
private theorem fact1249 : ¬(T2Space (sp26)) :=
  propLogic19 _ _ _ fact1246 fact1248 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp26)))
private theorem fact1250 : TopologyByExample.DSpace (sp26) :=
  propLogic37 _ _ fact467 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1251 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic38 _ _ fact469 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1252 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic40 _ _ fact470 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1253 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic97 _ _ _ fact471 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1254 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic38 _ _ fact472 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1255 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic38 _ _ fact473 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1256 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic38 _ _ fact474 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1257 : CompactSpace (sp26) :=
  propLogic37 _ _ fact475 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1258 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic38 _ _ fact476 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1259 : ¬(PrespectralSpace (sp26)) :=
  propLogic38 _ _ fact477 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1260 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic37 _ _ fact478 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1261 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic38 _ _ fact479 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1262 : LocallyPathConnectedSpace (sp26) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp50)))
private theorem fact1263 : LocallyConnectedSpace (sp26) :=
  propLogic3 _ _ fact1262 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp26)))
private theorem fact1264 : CountablyCompactSpace (sp50) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp65)))
private theorem fact1265 : CountablyCompactSpace (sp26) :=
  propLogic37 _ _ fact1264 («conditional_rule.closed-extension-countably-compact» (X := (sp50)))
private theorem fact1266 : ¬(FirstCountableTopology (sp26)) :=
  propLogic38 _ _ fact483 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1267 : ¬(PerfectlyNormalSpace (sp26)) :=
  propLogic11 _ _ _ fact1265 fact1266 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp26)))
private theorem fact1268 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic11 _ _ _ fact1263 fact1267 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp26)))
private theorem fact1269 : ¬(Finite (sp26)) :=
  propLogic38 _ _ fact481 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1270 : Countable (sp26) :=
  propLogic37 _ _ fact482 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1271 : ¬(SecondCountableTopology (sp26)) :=
  propLogic38 _ _ fact484 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1272 : BaireSpace (sp26) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1273 : T0Space (sp26) :=
  propLogic37 _ _ fact486 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1274 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic43 _ _ fact1044 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1275 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2656 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1276 : Nonempty (sp25) := by
  have h2657 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1275
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2657
  have h2655 : Nonempty (sp25) := inferInstance
  exact h2655
private theorem fact1277 : ¬(T1Space (sp7)) :=
  have _h2658 : Nonempty (sp25) := condition1276
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1278 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2661 : Nonempty (sp25) := condition1276
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1279 : ¬(T2Space (sp7)) :=
  have _h2664 : Nonempty (sp25) := condition1276
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1280 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic43 _ _ fact1049 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1281 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic43 _ _ fact1051 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1282 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic43 _ _ fact1053 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1283 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic43 _ _ fact1055 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1284 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic45 _ _ fact1057 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1285 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic43 _ _ fact1059 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1286 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic43 _ _ fact1061 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1287 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic43 _ _ fact1063 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1288 : CompactSpace (sp7) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1289 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic43 _ _ fact1067 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1290 : ¬(PrespectralSpace (sp7)) :=
  propLogic43 _ _ fact1069 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1291 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic45 _ _ fact1237 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1292 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ fact1238 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1293 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2693 : Nonempty (sp25) := condition1276
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1294 : ¬(Finite (sp7)) :=
  propLogic43 _ _ fact1240 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1295 : Countable (sp7) :=
  propLogic45 _ _ fact1076 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1296 : ¬(FirstCountableTopology (sp7)) :=
  propLogic43 _ _ fact1078 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1297 : ¬(SecondCountableTopology (sp7)) :=
  propLogic43 _ _ fact1080 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1298 : BaireSpace (sp7) :=
  propLogic45 _ _ fact1082 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1299 : T0Space (sp7) :=
  propLogic45 _ _ fact1084 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1300 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic38 _ _ fact512 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1301 : ¬(T1Space (sp38)) :=
  propLogic1 _ _ fact1300 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp38)))
private theorem fact1302 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic38 _ _ fact517 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1303 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic0 _ _ fact1302 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp38)))
private theorem fact1304 : TopologyByExample.PathPreconnectedSpace (sp38) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp61)))
private theorem fact1305 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp61)) :=
  have _h2720 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition122
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1306 : ¬(TopologyByExample.ArcConnectedSpace (sp38)) :=
  propLogic40 _ _ fact1305 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp61)))
private theorem fact1307 : ¬(T2Space (sp38)) :=
  propLogic19 _ _ _ fact1304 fact1306 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp38)))
private theorem fact1308 : TopologyByExample.DSpace (sp38) :=
  propLogic37 _ _ fact516 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1309 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic38 _ _ fact518 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1310 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic40 _ _ fact519 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1311 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic93 _ _ _ fact520 fact516 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1312 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic38 _ _ fact521 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1313 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic38 _ _ fact522 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1314 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic38 _ _ fact523 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1315 : CompactSpace (sp38) :=
  propLogic37 _ _ fact524 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1316 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic38 _ _ fact525 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1317 : ¬(PrespectralSpace (sp38)) :=
  propLogic38 _ _ fact526 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1318 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic37 _ _ fact527 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1319 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic38 _ _ fact528 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1320 : LocallyPathConnectedSpace (sp38) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp61)))
private theorem fact1321 : LocallyConnectedSpace (sp38) :=
  propLogic3 _ _ fact1320 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp38)))
private theorem fact1322 : CountablyCompactSpace (sp61) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1323 : CountablyCompactSpace (sp38) :=
  propLogic37 _ _ fact1322 («conditional_rule.closed-extension-countably-compact» (X := (sp61)))
private theorem fact1324 : ¬(FirstCountableTopology (sp38)) :=
  propLogic38 _ _ fact532 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1325 : ¬(PerfectlyNormalSpace (sp38)) :=
  propLogic11 _ _ _ fact1323 fact1324 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp38)))
private theorem fact1326 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic11 _ _ _ fact1321 fact1325 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp38)))
private theorem fact1327 : ¬(Finite (sp38)) :=
  propLogic38 _ _ fact530 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1328 : Countable (sp38) :=
  propLogic37 _ _ fact531 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1329 : ¬(SecondCountableTopology (sp38)) :=
  propLogic38 _ _ fact533 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1330 : BaireSpace (sp38) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1331 : T0Space (sp38) :=
  propLogic37 _ _ fact535 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1332 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic43 _ _ fact536 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact1333 : ¬(T1Space (sp19)) :=
  have _h2775 : Nonempty (sp43) := condition564
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1334 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2778 : Nonempty (sp43) := condition564
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1335 : ¬(T2Space (sp19)) :=
  have _h2781 : Nonempty (sp43) := condition564
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1336 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic43 _ _ fact540 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1337 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic43 _ _ fact541 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1338 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic43 _ _ fact542 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1339 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic95 _ _ fact543 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1340 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic96 _ _ _ fact544 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1341 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic43 _ _ fact545 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1342 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic43 _ _ fact546 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1343 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic45 _ _ fact547 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1344 : ¬(CompactSpace (sp19)) :=
  propLogic43 _ _ fact548 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1345 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic43 _ _ fact549 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1346 : ¬(PrespectralSpace (sp19)) :=
  propLogic43 _ _ fact550 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1347 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic43 _ _ fact551 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1348 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic43 _ _ fact552 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1349 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2810 : Nonempty (sp43) := condition564
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1350 : ¬(Finite (sp19)) :=
  propLogic43 _ _ fact554 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1351 : ¬(Countable (sp19)) :=
  propLogic43 _ _ fact555 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1352 : FirstCountableTopology (sp19) :=
  propLogic45 _ _ fact558 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1353 : ¬(SecondCountableTopology (sp19)) :=
  propLogic43 _ _ fact559 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1354 : BaireSpace (sp19) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1355 : T0Space (sp19) :=
  propLogic45 _ _ fact561 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1356 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic38 _ _ fact562 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1357 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic38 _ _ fact568 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1358 : ¬(T1Space (sp5)) :=
  propLogic1 _ _ fact1357 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp5)))
private theorem fact1359 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic38 _ _ fact579 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1360 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic1 _ _ fact1359 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1361 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp23)))
private theorem fact1362 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp23)) :=
  have _h2839 : Nonempty (sp43) := condition564
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp43)))
private theorem fact1363 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic40 _ _ fact1362 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp23)))
private theorem fact1364 : ¬(T2Space (sp5)) :=
  propLogic19 _ _ _ fact1361 fact1363 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1365 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic38 _ _ fact569 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1366 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic38 _ _ fact570 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1367 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic40 _ _ fact571 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1368 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic97 _ _ _ fact572 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1369 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic38 _ _ fact573 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1370 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic38 _ _ fact574 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1371 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic37 _ _ fact575 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1372 : CompactSpace (sp5) :=
  propLogic37 _ _ fact576 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1373 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic38 _ _ fact577 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1374 : ¬(PrespectralSpace (sp5)) :=
  propLogic38 _ _ fact578 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1375 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic38 _ _ fact580 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1376 : PreconnectedSpace (sp5) :=
  propLogic3 _ _ fact1361 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact1377 : ¬(SecondCountableTopology (sp5)) :=
  propLogic38 _ _ fact585 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1378 : ¬(IndiscreteTopology (sp5)) :=
  propLogic0 _ _ fact1377 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp5)))
private theorem fact1379 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic11 _ _ _ fact1376 fact1378 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact1380 : ¬(Finite (sp5)) :=
  propLogic38 _ _ fact582 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1381 : ¬(Countable (sp5)) :=
  propLogic38 _ _ fact583 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1382 : FirstCountableTopology (sp5) :=
  propLogic37 _ _ fact584 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1383 : BaireSpace (sp5) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1384 : T0Space (sp5) :=
  propLogic37 _ _ fact587 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1385 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic43 _ _ fact588 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1386 : Nonempty (sp51) := by
  have h2888 : Nonempty TopologyByExample.Helly.Space := condition606
  let : Nonempty TopologyByExample.Helly.Space := h2888
  have h2889 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2889
  have h2887 : Nonempty (sp51) := inferInstance
  exact h2887
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1387 : Nonempty (sp15) := by
  have h2890 : Nonempty (sp51) := condition1386
  let : Nonempty (sp51) := h2890
  have h2886 : Nonempty (sp15) := inferInstance
  exact h2886
private theorem fact1388 : ¬(T1Space (sp2)) :=
  have _h2891 : Nonempty (sp15) := condition1387
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1389 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h2894 : Nonempty (sp15) := condition1387
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1390 : ¬(T2Space (sp2)) :=
  have _h2897 : Nonempty (sp15) := condition1387
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1391 : TopologyByExample.DSpace (sp2) :=
  propLogic45 _ _ fact593 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1392 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic43 _ _ fact594 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1393 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic43 _ _ fact595 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1394 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic95 _ _ fact596 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1395 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic96 _ _ _ fact597 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1396 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic43 _ _ fact598 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1397 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic43 _ _ fact599 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1398 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic45 _ _ fact601 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1399 : CompactSpace (sp2) :=
  propLogic45 _ _ fact603 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1400 : LocallyCompactSpace (sp2) :=
  propLogic45 _ _ fact605 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1401 : ¬(PrespectralSpace (sp2)) :=
  propLogic43 _ _ fact609 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1402 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic43 _ _ fact611 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1403 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic43 _ _ fact613 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1404 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h2926 : Nonempty (sp15) := condition1387
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1405 : ¬(Finite (sp2)) :=
  propLogic43 _ _ fact615 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1406 : ¬(Countable (sp2)) :=
  propLogic43 _ _ fact617 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1407 : FirstCountableTopology (sp2) :=
  propLogic45 _ _ fact619 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1408 : ¬(SecondCountableTopology (sp2)) :=
  propLogic43 _ _ fact621 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1409 : BaireSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1410 : T0Space (sp2) :=
  propLogic45 _ _ fact624 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1411 : TopologyByExample.TDSpace (sp22) :=
  propLogic45 _ _ fact649 («conditional_rule.closed-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1412 : Nonempty (sp45) := by
  have h2944 : Nonempty TopologyByExample.Helly.Space := condition606
  let : Nonempty TopologyByExample.Helly.Space := h2944
  have h2943 : Nonempty (sp45) := inferInstance
  exact h2943
private theorem fact1413 : ¬(T1Space (sp22)) :=
  have _h2945 : Nonempty (sp45) := condition1412
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2948 : Nonempty (sp45) := condition1412
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1415 : ¬(T2Space (sp22)) :=
  have _h2951 : Nonempty (sp45) := condition1412
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1416 : TopologyByExample.DSpace (sp22) :=
  propLogic45 _ _ fact653 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic43 _ _ fact654 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic43 _ _ fact655 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic95 _ _ fact656 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic96 _ _ _ fact657 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic43 _ _ fact658 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic43 _ _ fact659 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1423 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic45 _ _ fact660 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1424 : CompactSpace (sp22) :=
  propLogic45 _ _ fact661 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1425 : LocallyCompactSpace (sp22) :=
  propLogic45 _ _ fact662 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1426 : ¬(PrespectralSpace (sp22)) :=
  propLogic43 _ _ fact663 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1427 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic43 _ _ fact664 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic43 _ _ fact665 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2980 : Nonempty (sp45) := condition1412
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1430 : ¬(Finite (sp22)) :=
  propLogic43 _ _ fact667 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1431 : ¬(Countable (sp22)) :=
  propLogic43 _ _ fact668 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1432 : FirstCountableTopology (sp22) :=
  propLogic45 _ _ fact669 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1433 : ¬(SecondCountableTopology (sp22)) :=
  propLogic43 _ _ fact670 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1434 : BaireSpace (sp22) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1435 : T0Space (sp22) :=
  propLogic45 _ _ fact672 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1436 : TopologyByExample.TDSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact141 Shared02.fact321 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1437 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2998 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2998
private theorem fact1438 : ¬(T1Space (sp48)) :=
  have _h2997 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h2999 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic61 _ _ _ Shared02.fact322 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1439 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h3002 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3003 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic66 _ _ _ Shared02.fact316 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1440 : ¬(T2Space (sp48)) :=
  have _h3006 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3007 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic61 _ _ _ Shared02.fact323 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1441 : TopologyByExample.DSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact160 Shared02.fact313 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1442 : TopologyByExample.SoberSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact164 Shared02.fact319 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1443 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic4 _ _ fact1442 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1444 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h3016 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3017 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic56 _ _ _ Shared02.fact140 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1445 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h3020 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3021 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic58 _ _ _ _ _ Shared02.fact166 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1446 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h3024 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3025 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic56 _ _ _ Shared02.fact143 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1447 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h3028 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3029 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic56 _ _ _ Shared02.fact142 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1448 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact159 Shared02.fact311 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1449 : CompactSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact144 Shared02.fact308 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1450 : LocallyCompactSpace (sp48) :=
  propLogic26 _ _ _ Shared02.fact158 Shared02.fact310 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1451 : ¬(PrespectralSpace (sp48)) :=
  have _h3038 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3039 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic56 _ _ _ Shared02.fact157 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1452 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h3042 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3043 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic54 _ _ _ _ _ Shared02.fact307 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1453 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h3046 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3047 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic56 _ _ _ Shared02.fact165 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1454 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h3050 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3051 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic56 _ _ _ Shared02.fact156 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1455 : ¬(Finite (sp48)) :=
  have _h3054 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3055 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic56 _ _ _ Shared02.fact162 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1456 : ¬(Countable (sp48)) :=
  have _h3058 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3059 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic56 _ _ _ Shared02.fact138 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1457 : FirstCountableTopology (sp48) :=
  propLogic26 _ _ _ Shared02.fact163 Shared02.fact315 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1458 : ¬(SecondCountableTopology (sp48)) :=
  have _h3064 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic40 _ _ Shared02.fact161 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1459 : BaireSpace (sp48) :=
  have _h3067 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3068 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic59 _ _ _ _ _ _ _ Shared02.fact148 Shared02.fact310 Shared02.fact325 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1460 : T0Space (sp48) :=
  propLogic26 _ _ _ Shared02.fact167 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1461 : TopologyByExample.TDSpace (sp51) :=
  propLogic29 _ _ _ Shared02.fact141 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1462 : T1Space (sp51) :=
  propLogic29 _ _ _ Shared02.fact134 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1463 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3077 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3078 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic71 _ _ _ Shared03.fact482 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1464 : ¬(T2Space (sp51)) :=
  have _h3081 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3082 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic67 _ _ _ Shared03.fact500 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1465 : TopologyByExample.SoberSpace (sp51) :=
  propLogic29 _ _ _ Shared02.fact164 Shared03.fact545 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1466 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic4 _ _ fact1465 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact1467 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h3089 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3090 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic67 _ _ _ Shared03.fact442 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1468 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h3093 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3094 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic72 _ _ _ _ _ Shared03.fact487 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1469 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h3097 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3098 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic67 _ _ _ Shared03.fact447 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1470 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h3101 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3102 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic67 _ _ _ Shared03.fact446 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3105 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic67 _ _ _ Shared03.fact440 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1472 : ¬(Finite (sp51)) :=
  have _h3109 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3110 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic67 _ _ _ Shared03.fact475 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1473 : BaireSpace (sp51) :=
  have _h3113 : Nonempty TopologyByExample.Helly.Space := condition606
  have _h3114 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition607
  propLogic74 _ _ _ _ _ _ _ Shared02.fact148 Shared03.fact467 Shared03.fact546 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1474 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic43 _ _ fact673 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1475 : ¬(T1Space (sp40)) :=
  have _h3119 : Nonempty (sp63) := condition698
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1476 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h3122 : Nonempty (sp63) := condition698
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1477 : ¬(T2Space (sp40)) :=
  have _h3125 : Nonempty (sp63) := condition698
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1478 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic43 _ _ fact677 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1479 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic43 _ _ fact678 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1480 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic43 _ _ fact679 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1481 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic95 _ _ fact680 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1482 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic96 _ _ _ fact681 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1483 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic43 _ _ fact682 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1484 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic43 _ _ fact683 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1485 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic45 _ _ fact684 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1486 : ¬(CompactSpace (sp40)) :=
  propLogic43 _ _ fact685 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1487 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic43 _ _ fact686 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1488 : ¬(PrespectralSpace (sp40)) :=
  propLogic43 _ _ fact687 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1489 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic45 _ _ fact688 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1490 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic43 _ _ fact689 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h3154 : Nonempty (sp63) := condition698
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1492 : ¬(Finite (sp40)) :=
  propLogic43 _ _ fact691 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1493 : ¬(Countable (sp40)) :=
  propLogic43 _ _ fact692 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1494 : FirstCountableTopology (sp40) :=
  propLogic45 _ _ fact693 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1495 : ¬(SecondCountableTopology (sp40)) :=
  propLogic43 _ _ fact694 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1496 : BaireSpace (sp40) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1497 : T0Space (sp40) :=
  propLogic45 _ _ fact696 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1498 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic38 _ _ fact697 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1499 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic38 _ _ fact702 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1500 : ¬(T1Space (sp20)) :=
  propLogic1 _ _ fact1499 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp20)))
private theorem fact1501 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic38 _ _ fact703 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1502 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic0 _ _ fact1501 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp20)))
private theorem fact1503 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1504 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3183 : Nonempty (sp63) := condition698
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1505 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic40 _ _ fact1504 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1506 : ¬(T2Space (sp20)) :=
  propLogic19 _ _ _ fact1503 fact1505 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact1507 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic38 _ _ fact704 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1508 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic40 _ _ fact705 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1509 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic97 _ _ _ fact706 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1510 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic38 _ _ fact707 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1511 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic38 _ _ fact708 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1512 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic37 _ _ fact709 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1513 : CompactSpace (sp20) :=
  propLogic37 _ _ fact710 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1514 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic38 _ _ fact711 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1515 : ¬(PrespectralSpace (sp20)) :=
  propLogic38 _ _ fact712 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1516 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic37 _ _ fact713 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic38 _ _ fact714 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1518 : PreconnectedSpace (sp20) :=
  propLogic3 _ _ fact1503 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp20)))
private theorem fact1519 : ¬(SecondCountableTopology (sp20)) :=
  propLogic38 _ _ fact719 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1520 : ¬(IndiscreteTopology (sp20)) :=
  propLogic0 _ _ fact1519 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp20)))
private theorem fact1521 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic11 _ _ _ fact1518 fact1520 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp20)))
private theorem fact1522 : ¬(Finite (sp20)) :=
  propLogic38 _ _ fact716 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1523 : ¬(Countable (sp20)) :=
  propLogic38 _ _ fact717 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1524 : FirstCountableTopology (sp20) :=
  propLogic37 _ _ fact718 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1525 : BaireSpace (sp20) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1526 : T0Space (sp20) :=
  propLogic37 _ _ fact721 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1527 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic43 _ _ fact722 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1528 : Nonempty (sp46) := by
  have h3231 : Nonempty TopologyByExample.Helly.Space := condition606
  let : Nonempty TopologyByExample.Helly.Space := h3231
  have h3230 : Nonempty (sp46) := inferInstance
  exact h3230
private theorem fact1529 : ¬(T1Space (sp24)) :=
  have _h3232 : Nonempty (sp46) := condition1528
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1530 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3235 : Nonempty (sp46) := condition1528
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1531 : ¬(T2Space (sp24)) :=
  have _h3238 : Nonempty (sp46) := condition1528
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1532 : TopologyByExample.DSpace (sp24) :=
  propLogic45 _ _ fact726 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1533 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic43 _ _ fact727 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1534 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic43 _ _ fact728 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1535 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic95 _ _ fact729 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1536 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic96 _ _ _ fact730 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1537 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic43 _ _ fact731 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1538 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic43 _ _ fact732 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1539 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic45 _ _ fact733 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1540 : CompactSpace (sp24) :=
  propLogic45 _ _ fact734 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1541 : LocallyCompactSpace (sp24) :=
  propLogic45 _ _ fact735 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1542 : ¬(PrespectralSpace (sp24)) :=
  propLogic43 _ _ fact736 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1543 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic45 _ _ fact737 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1544 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic43 _ _ fact738 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1545 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3267 : Nonempty (sp46) := condition1528
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1546 : ¬(Finite (sp24)) :=
  propLogic43 _ _ fact740 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1547 : ¬(Countable (sp24)) :=
  propLogic43 _ _ fact741 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1548 : FirstCountableTopology (sp24) :=
  propLogic45 _ _ fact742 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1549 : ¬(SecondCountableTopology (sp24)) :=
  propLogic43 _ _ fact743 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1550 : BaireSpace (sp24) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1551 : T0Space (sp24) :=
  propLogic45 _ _ fact745 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1552 : TopologyByExample.TDSpace (sp47) :=
  propLogic45 _ _ fact746 («conditional_rule.closed-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1553 : Nonempty (sp64) := by
  have h3285 : Nonempty TopologyByExample.Helly.Space := condition606
  let : Nonempty TopologyByExample.Helly.Space := h3285
  have h3284 : Nonempty (sp64) := inferInstance
  exact h3284
private theorem fact1554 : ¬(T1Space (sp47)) :=
  have _h3286 : Nonempty (sp64) := condition1553
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1555 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3289 : Nonempty (sp64) := condition1553
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1556 : ¬(T2Space (sp47)) :=
  have _h3292 : Nonempty (sp64) := condition1553
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1557 : TopologyByExample.DSpace (sp47) :=
  propLogic45 _ _ fact750 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1558 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic43 _ _ fact751 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1559 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic43 _ _ fact752 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1560 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic95 _ _ fact753 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1561 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic96 _ _ _ fact754 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1562 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic43 _ _ fact755 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1563 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic43 _ _ fact756 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1564 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic45 _ _ fact757 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1565 : CompactSpace (sp47) :=
  propLogic45 _ _ fact758 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1566 : LocallyCompactSpace (sp47) :=
  propLogic45 _ _ fact759 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1567 : ¬(PrespectralSpace (sp47)) :=
  propLogic43 _ _ fact760 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1568 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic45 _ _ fact761 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1569 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic43 _ _ fact762 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1570 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h3321 : Nonempty (sp64) := condition1553
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1571 : ¬(Finite (sp47)) :=
  propLogic43 _ _ fact764 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1572 : ¬(Countable (sp47)) :=
  propLogic43 _ _ fact765 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1573 : FirstCountableTopology (sp47) :=
  propLogic45 _ _ fact766 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1574 : ¬(SecondCountableTopology (sp47)) :=
  propLogic43 _ _ fact767 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1575 : BaireSpace (sp47) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1576 : T0Space (sp47) :=
  propLogic45 _ _ fact769 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1577 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic61 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1578 : ¬(T1Space (sp58)) :=
  propLogic61 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1579 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic61 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1580 : ¬(T2Space (sp58)) :=
  propLogic61 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1581 : TopologyByExample.DSpace (sp58) :=
  propLogic77 _ _ _ Shared02.fact160 Shared03.fact407 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic77 _ _ _ Shared02.fact168 Shared03.fact409 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : TopologyByExample.SoberSpace (sp58) :=
  propLogic77 _ _ _ Shared02.fact164 Shared03.fact408 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1584 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic56 _ _ _ Shared02.fact140 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic56 _ _ _ Shared02.fact166 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic56 _ _ _ Shared02.fact143 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic56 _ _ _ Shared02.fact142 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic77 _ _ _ Shared02.fact159 Shared03.fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : CompactSpace (sp58) :=
  propLogic77 _ _ _ Shared02.fact144 Shared03.fact415 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : LocallyCompactSpace (sp58) :=
  propLogic77 _ _ _ Shared02.fact158 Shared03.fact406 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : ¬(PrespectralSpace (sp58)) :=
  propLogic56 _ _ _ Shared02.fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1592 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic77 _ _ _ Shared02.fact150 Shared03.fact806 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1593 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic56 _ _ _ Shared02.fact165 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1594 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic56 _ _ _ Shared02.fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1595 : ¬(Finite (sp58)) :=
  propLogic56 _ _ _ Shared02.fact162 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1596 : ¬(Countable (sp58)) :=
  propLogic56 _ _ _ Shared02.fact138 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1597 : FirstCountableTopology (sp58) :=
  propLogic77 _ _ _ Shared02.fact163 Shared03.fact426 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1598 : ¬(SecondCountableTopology (sp58)) :=
  propLogic56 _ _ _ Shared02.fact161 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1599 : BaireSpace (sp58) :=
  propLogic77 _ _ _ Shared02.fact148 Shared03.fact803 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1600 : T0Space (sp58) :=
  propLogic77 _ _ _ Shared02.fact167 Shared03.fact397 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1601 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic43 _ _ fact27 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact1602 : ¬(T1Space (sp36)) :=
  have _h3386 : Nonempty (sp59) := condition772
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1603 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h3389 : Nonempty (sp59) := condition772
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1604 : ¬(T2Space (sp36)) :=
  have _h3392 : Nonempty (sp59) := condition772
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1605 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic43 _ _ fact41 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1606 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic43 _ _ fact43 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1607 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic43 _ _ fact48 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1608 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic95 _ _ fact53 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1609 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic96 _ _ _ fact56 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1610 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic43 _ _ fact60 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1611 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic43 _ _ fact62 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1612 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic45 _ _ fact64 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1613 : ¬(CompactSpace (sp36)) :=
  propLogic43 _ _ fact67 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1614 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic43 _ _ fact69 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1615 : ¬(PrespectralSpace (sp36)) :=
  propLogic43 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1616 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic43 _ _ fact74 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1617 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic43 _ _ fact77 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1618 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h3421 : Nonempty (sp59) := condition772
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1619 : ¬(Finite (sp36)) :=
  propLogic43 _ _ fact84 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1620 : ¬(Countable (sp36)) :=
  propLogic43 _ _ fact86 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1621 : FirstCountableTopology (sp36) :=
  propLogic45 _ _ fact557 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1622 : SecondCountableTopology (sp36) :=
  propLogic45 _ _ fact770 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1623 : BaireSpace (sp36) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1624 : T0Space (sp36) :=
  propLogic45 _ _ fact93 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1625 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic38 _ _ fact771 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1626 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic38 _ _ fact776 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1627 : ¬(T1Space (sp16)) :=
  propLogic1 _ _ fact1626 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact1628 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic38 _ _ fact787 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1629 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic1 _ _ fact1628 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact1630 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp41)))
private theorem fact1631 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp41)) :=
  have _h3450 : Nonempty (sp59) := condition772
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp59)))
private theorem fact1632 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic40 _ _ fact1631 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp41)))
private theorem fact1633 : ¬(T2Space (sp16)) :=
  propLogic19 _ _ _ fact1630 fact1632 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact1634 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic38 _ _ fact777 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1635 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic38 _ _ fact778 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1636 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic40 _ _ fact779 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1637 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic97 _ _ _ fact780 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1638 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic38 _ _ fact781 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1639 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic38 _ _ fact782 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1640 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic37 _ _ fact783 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1641 : CompactSpace (sp16) :=
  propLogic37 _ _ fact784 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1642 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic38 _ _ fact785 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1643 : ¬(PrespectralSpace (sp16)) :=
  propLogic38 _ _ fact786 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1644 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic38 _ _ fact788 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1645 : PreconnectedSpace (sp16) :=
  propLogic3 _ _ fact1630 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp16)))
private theorem fact1646 : ¬(IndiscreteTopology (sp16)) :=
  propLogic0 _ _ fact1644 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp16)))
private theorem fact1647 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic11 _ _ _ fact1645 fact1646 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp16)))
private theorem fact1648 : ¬(Finite (sp16)) :=
  propLogic38 _ _ fact790 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1649 : ¬(Countable (sp16)) :=
  propLogic38 _ _ fact791 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1650 : FirstCountableTopology (sp16) :=
  propLogic37 _ _ fact792 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1651 : SecondCountableTopology (sp16) :=
  propLogic37 _ _ fact793 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1652 : BaireSpace (sp16) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1653 : T0Space (sp16) :=
  propLogic37 _ _ fact795 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1654 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic38 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1655 : ¬(T1Space (sp56)) :=
  have _h3497 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1656 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h3500 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1657 : ¬(T2Space (sp56)) :=
  have _h3503 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1658 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic38 _ _ fact29 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1659 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic38 _ _ fact34 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1660 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic38 _ _ fact47 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1661 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic40 _ _ fact52 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1662 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic97 _ _ _ fact55 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1663 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic38 _ _ fact59 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1664 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic38 _ _ fact58 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1665 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic37 _ _ fact45 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1666 : ¬(CompactSpace (sp56)) :=
  propLogic38 _ _ fact66 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1667 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic38 _ _ fact46 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1668 : ¬(PrespectralSpace (sp56)) :=
  propLogic38 _ _ fact71 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1669 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic37 _ _ fact236 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1670 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic38 _ _ fact76 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1671 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h3532 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1672 : ¬(Finite (sp56)) :=
  propLogic38 _ _ fact83 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1673 : ¬(Countable (sp56)) :=
  propLogic38 _ _ fact51 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1674 : FirstCountableTopology (sp56) :=
  propLogic37 _ _ fact556 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1675 : SecondCountableTopology (sp56) :=
  propLogic37 _ _ fact50 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1676 : BaireSpace (sp56) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1677 : T0Space (sp56) :=
  propLogic37 _ _ fact33 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1678 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic38 _ _ fact796 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1679 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic38 _ _ fact800 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1680 : ¬(T1Space (sp37)) :=
  propLogic1 _ _ fact1679 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp37)))
private theorem fact1681 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic38 _ _ fact801 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1682 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic0 _ _ fact1681 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp37)))
private theorem fact1683 : TopologyByExample.PathPreconnectedSpace (sp37) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact1684 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  have _h3561 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1685 : ¬(TopologyByExample.ArcConnectedSpace (sp37)) :=
  propLogic40 _ _ fact1684 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact1686 : ¬(T2Space (sp37)) :=
  propLogic19 _ _ _ fact1683 fact1685 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp37)))
private theorem fact1687 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic38 _ _ fact802 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1688 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic40 _ _ fact803 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1689 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic97 _ _ _ fact804 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1690 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic38 _ _ fact805 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1691 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic38 _ _ fact806 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1692 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic37 _ _ fact807 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1693 : CompactSpace (sp37) :=
  propLogic37 _ _ fact808 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1694 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic38 _ _ fact809 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1695 : ¬(PrespectralSpace (sp37)) :=
  propLogic38 _ _ fact810 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1696 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic37 _ _ fact811 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1697 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic38 _ _ fact812 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1698 : PreconnectedSpace (sp37) :=
  propLogic3 _ _ fact1683 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp37)))
private theorem fact1699 : ¬(IndiscreteTopology (sp37)) :=
  propLogic0 _ _ fact1697 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp37)))
private theorem fact1700 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic11 _ _ _ fact1698 fact1699 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp37)))
private theorem fact1701 : ¬(Finite (sp37)) :=
  propLogic38 _ _ fact814 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1702 : ¬(Countable (sp37)) :=
  propLogic38 _ _ fact815 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1703 : FirstCountableTopology (sp37) :=
  propLogic37 _ _ fact816 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1704 : SecondCountableTopology (sp37) :=
  propLogic37 _ _ fact817 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1705 : BaireSpace (sp37) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1706 : T0Space (sp37) :=
  propLogic37 _ _ fact819 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1707 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1224 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1708 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic116 _ _ _ _ fact1193 fact1707 fact1219 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1709 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1708 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1710 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic10 _ _ _ fact1195 fact1709 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1711 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic14 _ _ _ fact1193 fact1219 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1712 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1711 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1713 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1712 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1714 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1713 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1715 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic9 _ _ _ fact1205 fact1712 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1716 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1717 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1716 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1718 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1717 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1719 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1712 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1720 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1718 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1721 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1718 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1722 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1224 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
-- 00001000100000000000000: sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (272 : Nat).testBit i.val) :=
  Core.mk_realises 272 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact23, realises12⟩
-- 00000000000100000000000: sum(spec-reals, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact28, fact32, fact37, fact40, fact42, fact44, fact49, fact54, fact57, fact61, fact63, fact65, fact68, fact70, fact73, fact75, fact78, fact82, fact85, fact87, fact88, fact89, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (2048 : Nat).testBit i.val) :=
  Core.mk_realises 2048 (dec_false fact28) (dec_false fact32) (dec_false fact37) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact49) (dec_false fact54) (dec_false fact57) (dec_false fact61) (dec_false fact63) (dec_true fact65) (dec_false fact68) (dec_false fact70) (dec_false fact73) (dec_false fact75) (dec_false fact78) (dec_false fact82) (dec_false fact85) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact94, realises13⟩
-- 00000000100010000000000: open-extension(sum(real-scott, sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) := ⟨fact95, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4352 : Nat).testBit i.val) :=
  Core.mk_realises 4352 (dec_false fact95) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact120, realises24⟩
-- 00001000100010000000000: open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact121, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4368 : Nat).testBit i.val) :=
  Core.mk_realises 4368 (dec_false fact121) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact146, realises25⟩
-- 00000000000110000000000: open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact147, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (6144 : Nat).testBit i.val) :=
  Core.mk_realises 6144 (dec_false fact147) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact172, realises26⟩
-- 00000000100000010000000: sum(real-scott, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33024 : Nat).testBit i.val) :=
  Core.mk_realises 33024 (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact196, realises73⟩
-- 00001000100000010000000: sum(either-or, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33040 : Nat).testBit i.val) :=
  Core.mk_realises 33040 (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact220, realises74⟩
-- 00000000000100010000000: sum(spec-reals, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (34816 : Nat).testBit i.val) :=
  Core.mk_realises 34816 (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (34816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact245, realises75⟩
-- 00000000100010010000000: open-extension(sum(real-scott, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact246, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37120 : Nat).testBit i.val) :=
  Core.mk_realises 37120 (dec_false fact246) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact270, realises87⟩
-- 00001000100010010000000: open-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact271, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37136 : Nat).testBit i.val) :=
  Core.mk_realises 37136 (dec_false fact271) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact297, realises88⟩
-- 00000000000110010000000: open-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact298, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (38912 : Nat).testBit i.val) :=
  Core.mk_realises 38912 (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (38912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact322, realises89⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact346, realises142⟩
-- 00001000100000000001000: sum(johnstone-dcpo, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, Shared01.fact974, fact355, Shared01.fact951, Shared01.fact957, fact356, Shared01.fact968, fact357, Shared01.fact953, fact358, fact359, fact360, fact361, Shared01.fact965, Shared01.fact976, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524560 : Nat).testBit i.val) :=
  Core.mk_realises 524560 (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true Shared01.fact974) (dec_false fact355) (dec_false Shared01.fact951) (dec_false Shared01.fact957) (dec_false fact356) (dec_false Shared01.fact968) (dec_false fact357) (dec_false Shared01.fact953) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_false Shared01.fact965) (dec_false Shared01.fact976) (dec_false fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, Shared01.fact984, realises143⟩
-- 00000000100010000001000: open-extension(sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact363, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528640 : Nat).testBit i.val) :=
  Core.mk_realises 528640 (dec_false fact363) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact387, realises154⟩
-- 00001000100010000001000: open-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact388, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (528656 : Nat).testBit i.val) :=
  Core.mk_realises 528656 (dec_false fact388) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_true fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact412, realises155⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact436, realises168⟩
-- 00000000100000010001000: sum(johnstone-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (557312 : Nat).testBit i.val) :=
  Core.mk_realises 557312 (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact460, realises180⟩
-- 00001000100000010001000: johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared03.fact34, Shared02.fact190, Shared02.fact184, Shared02.fact191, Shared03.fact28, Shared03.fact31, Shared03.fact32, Shared03.fact1, Shared03.fact27, Shared03.fact6, Shared03.fact5, Shared03.fact14, Shared03.fact12, Shared03.fact15, Shared03.fact16, Shared03.fact10, Shared03.fact25, Shared02.fact193, Shared03.fact19, Shared03.fact3, Shared03.fact0, Shared03.fact4, Shared02.fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared03.fact34) (dec_false Shared02.fact190) (dec_false Shared02.fact184) (dec_false Shared02.fact191) (dec_true Shared03.fact28) (dec_false Shared03.fact31) (dec_false Shared03.fact32) (dec_false Shared03.fact1) (dec_true Shared03.fact27) (dec_false Shared03.fact6) (dec_false Shared03.fact5) (dec_false Shared03.fact14) (dec_false Shared03.fact12) (dec_false Shared03.fact15) (dec_false Shared03.fact16) (dec_true Shared03.fact10) (dec_false Shared03.fact25) (dec_false Shared02.fact193) (dec_false Shared03.fact19) (dec_true Shared03.fact3) (dec_false Shared03.fact0) (dec_false Shared03.fact4) (dec_false Shared02.fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared03.fact36, realises181⟩
-- 00001000000010010001000: open-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact461, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (561168 : Nat).testBit i.val) :=
  Core.mk_realises 561168 (dec_false fact461) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_true fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact486, realises184⟩
-- 00000000100010010001000: open-extension(sum(johnstone-dcpo, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact487, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (561408 : Nat).testBit i.val) :=
  Core.mk_realises 561408 (dec_false fact487) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_true fact500) (dec_false fact501) (dec_false fact502) (dec_true fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact511, realises193⟩
-- 00001000100010010001000: open-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (561424 : Nat).testBit i.val) :=
  Core.mk_realises 561424 (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_true fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact535, realises194⟩
-- 00000000000100000000100: sum(long-ray, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact558, fact559, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_true fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact558) (dec_false fact559) (dec_false fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact561, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact562, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false fact562) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_true fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_false fact585) (dec_false fact586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact587, realises226⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact588, fact589, fact590, fact591, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact601, fact603, fact605, fact609, fact611, fact613, fact614, fact615, fact617, fact619, fact621, fact622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_true fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_true fact601) (dec_true fact603) (dec_true fact605) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact617) (dec_true fact619) (dec_false fact621) (dec_false fact622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact624, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_true fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_true fact637) (dec_true fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact645) (dec_false fact646) (dec_false fact647)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact648, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true fact649) (dec_true fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_true fact661) (dec_true fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_true fact669) (dec_false fact670) (dec_false fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact672, realises239⟩
-- 00000000000100010000100: sum(long-ray, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness271 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises271 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  Core.mk_realises 1083392 (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_false fact694) (dec_false fact695)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact696, realises271⟩
-- 00000000000110010000100: open-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness278 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact697, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises278 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  Core.mk_realises 1087488 (dec_false fact697) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_true fact709) (dec_true fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact721, realises278⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_true fact734) (dec_true fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact745, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_true fact757) (dec_true fact758) (dec_true fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact769, realises291⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact27, fact31, fact36, fact39, fact41, fact43, fact48, fact53, fact56, fact60, fact62, fact64, fact67, fact69, fact72, fact74, fact77, fact81, fact84, fact86, fact557, fact770, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact27) (dec_false fact31) (dec_false fact36) (dec_false fact39) (dec_false fact41) (dec_false fact43) (dec_false fact48) (dec_false fact53) (dec_false fact56) (dec_false fact60) (dec_false fact62) (dec_true fact64) (dec_false fact67) (dec_false fact69) (dec_false fact72) (dec_false fact74) (dec_false fact77) (dec_false fact81) (dec_false fact84) (dec_false fact86) (dec_true fact557) (dec_true fact770) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact93, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact771, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact771) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_true fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_true fact793) (dec_false fact794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact795, realises338⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨fact24, fact30, fact35, fact38, fact29, fact34, fact47, fact52, fact55, fact59, fact58, fact45, fact66, fact46, fact71, fact236, fact76, fact80, fact83, fact51, fact556, fact50, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false fact24) (dec_false fact30) (dec_false fact35) (dec_false fact38) (dec_false fact29) (dec_false fact34) (dec_false fact47) (dec_false fact52) (dec_false fact55) (dec_false fact59) (dec_false fact58) (dec_true fact45) (dec_false fact66) (dec_false fact46) (dec_false fact71) (dec_true fact236) (dec_false fact76) (dec_false fact80) (dec_false fact83) (dec_false fact51) (dec_true fact556) (dec_true fact50) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, fact33, realises379⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_true fact807) (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_true fact817) (dec_false fact818)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact819, realises386⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact843, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact867, realises512⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact868, fact869, fact871, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact870, fact887, fact894, fact895, fact896, fact892, fact897, fact898⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact868) (dec_false fact869) (dec_false fact871) (dec_false fact875) (dec_true fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact870) (dec_false fact887) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact892) (dec_false fact897) (dec_true fact898)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact899, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact900, fact902, fact904, fact908, fact901, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact903, fact919, fact926, fact927, fact928, fact924, fact929, fact930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact900) (dec_false fact902) (dec_false fact904) (dec_false fact908) (dec_false fact901) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_true fact916) (dec_false fact917) (dec_false fact918) (dec_false fact903) (dec_false fact919) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact924) (dec_false fact929) (dec_true fact930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact931, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact955, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact979, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact980, fact981, fact983, fact987, fact988, fact982, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1006, fact1007, fact1008, fact1004, fact1009, fact1010⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact980) (dec_false fact981) (dec_false fact983) (dec_false fact987) (dec_true fact988) (dec_false fact982) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1004) (dec_false fact1009) (dec_true fact1010)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1011, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1012, fact1014, fact1016, fact1020, fact1013, fact1015, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1038, fact1039, fact1040, fact1036, fact1041, fact1042⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1012) (dec_false fact1014) (dec_false fact1016) (dec_false fact1020) (dec_false fact1013) (dec_false fact1015) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_true fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_false fact1031) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1036) (dec_false fact1041) (dec_true fact1042)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1043, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1045, fact1046, fact1047, fact1048, fact1050, fact1052, fact1054, fact1056, fact1058, fact1060, fact1062, fact1064, fact1066, fact1068, fact1070, fact1071, fact1072, fact1073, fact1074, fact1077, fact1079, fact1081, fact1083⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1050) (dec_false fact1052) (dec_false fact1054) (dec_false fact1056) (dec_true fact1058) (dec_false fact1060) (dec_false fact1062) (dec_false fact1064) (dec_false fact1066) (dec_false fact1068) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1077) (dec_false fact1079) (dec_false fact1081) (dec_true fact1083)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1085, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1109, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1110, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1110) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1135, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1136, fact1137, fact1139, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1138, fact1155, fact1162, fact1163, fact1164, fact1160, fact1165, fact1166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1136) (dec_false fact1137) (dec_false fact1139) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1138) (dec_false fact1155) (dec_false fact1162) (dec_false fact1163) (dec_true fact1164) (dec_false fact1160) (dec_false fact1165) (dec_true fact1166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1167, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1191, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1196, fact1197, fact1199, fact1200, fact1202, fact1204, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1216, fact1217, fact1222, fact1223, fact1227, fact1228, fact1229, fact1231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1196) (dec_true fact1197) (dec_true fact1199) (dec_true fact1200) (dec_true fact1202) (dec_true fact1204) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1216) (dec_false fact1217) (dec_false fact1222) (dec_false fact1223) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1233, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1044, fact1234, fact1235, fact1236, fact1049, fact1051, fact1053, fact1055, fact1057, fact1059, fact1061, fact1063, fact1065, fact1067, fact1069, fact1237, fact1238, fact1239, fact1240, fact1076, fact1078, fact1080, fact1082⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1044) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1049) (dec_false fact1051) (dec_false fact1053) (dec_false fact1055) (dec_true fact1057) (dec_false fact1059) (dec_false fact1061) (dec_false fact1063) (dec_false fact1065) (dec_false fact1067) (dec_false fact1069) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1076) (dec_false fact1078) (dec_false fact1080) (dec_true fact1082)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1084, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared03.fact35, Shared03.fact38, Shared03.fact23, Shared03.fact39, fact1241, Shared03.fact40, Shared03.fact33, Shared03.fact2, Shared03.fact29, Shared03.fact7, Shared03.fact9, Shared03.fact18, Shared03.fact13, Shared03.fact24, Shared03.fact17, Shared03.fact11, Shared03.fact26, Shared03.fact41, Shared03.fact20, fact1075, Shared03.fact21, Shared03.fact30, Shared03.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared03.fact35) (dec_false Shared03.fact38) (dec_false Shared03.fact23) (dec_false Shared03.fact39) (dec_true fact1241) (dec_false Shared03.fact40) (dec_false Shared03.fact33) (dec_false Shared03.fact2) (dec_true Shared03.fact29) (dec_false Shared03.fact7) (dec_false Shared03.fact9) (dec_false Shared03.fact18) (dec_false Shared03.fact13) (dec_false Shared03.fact24) (dec_false Shared03.fact17) (dec_true Shared03.fact11) (dec_false Shared03.fact26) (dec_false Shared03.fact41) (dec_false Shared03.fact20) (dec_true fact1075) (dec_false Shared03.fact21) (dec_false Shared03.fact30) (dec_true Shared03.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared03.fact37, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1242, fact1243, fact1245, fact1249, fact1250, fact1244, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1268, fact1269, fact1270, fact1266, fact1271, fact1272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1242) (dec_false fact1243) (dec_false fact1245) (dec_false fact1249) (dec_true fact1250) (dec_false fact1244) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260) (dec_false fact1261) (dec_false fact1268) (dec_false fact1269) (dec_true fact1270) (dec_false fact1266) (dec_false fact1271) (dec_true fact1272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1273, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1274, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1274) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1299, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1300, fact1301, fact1303, fact1307, fact1308, fact1302, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1326, fact1327, fact1328, fact1324, fact1329, fact1330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1300) (dec_false fact1301) (dec_false fact1303) (dec_false fact1307) (dec_true fact1308) (dec_false fact1302) (dec_false fact1309) (dec_false fact1310) (dec_true fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317) (dec_true fact1318) (dec_false fact1319) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_false fact1324) (dec_false fact1329) (dec_true fact1330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1331, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_false fact1353) (dec_true fact1354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1355, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1356, fact1358, fact1360, fact1364, fact1357, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1359, fact1375, fact1379, fact1380, fact1381, fact1382, fact1377, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1356) (dec_false fact1358) (dec_false fact1360) (dec_false fact1364) (dec_false fact1357) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_true fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1359) (dec_false fact1375) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1377) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1384, realises755⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1385, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1385) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_true fact1407) (dec_false fact1408) (dec_true fact1409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1410, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1411, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1411) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_false fact1433) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1435, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1436, fact1438, fact1439, fact1440, fact1441, fact1443, fact1442, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1436) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_true fact1443) (dec_true fact1442) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_true fact1459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1460, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1461, fact1462, fact1463, fact1464, fact592, fact1466, fact1465, fact1467, fact1468, fact1469, fact1470, fact600, fact602, fact604, fact608, fact610, fact612, fact1471, fact1472, fact616, fact618, fact620, fact1473⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1461) (dec_true fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact592) (dec_true fact1466) (dec_true fact1465) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_true fact600) (dec_true fact602) (dec_true fact604) (dec_false fact608) (dec_false fact610) (dec_false fact612) (dec_false fact1471) (dec_false fact1472) (dec_false fact616) (dec_true fact618) (dec_false fact620) (dec_true fact1473)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact623, realises774⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_false fact1495) (dec_true fact1496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1497, realises817⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1498, fact1500, fact1502, fact1506, fact1499, fact1501, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1521, fact1522, fact1523, fact1524, fact1519, fact1525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1498) (dec_false fact1500) (dec_false fact1502) (dec_false fact1506) (dec_false fact1499) (dec_false fact1501) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_false fact1517) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_false fact1519) (dec_true fact1525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1526, realises824⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1527, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1527) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_false fact1542) (dec_true fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1548) (dec_false fact1549) (dec_true fact1550)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1551, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1552, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1552) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_false fact1567) (dec_true fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_false fact1574) (dec_true fact1575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1576, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_false fact1591) (dec_true fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_true fact1599)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1600, realises841⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1624, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1625, fact1627, fact1629, fact1633, fact1626, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1628, fact1644, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1625) (dec_false fact1627) (dec_false fact1629) (dec_false fact1633) (dec_false fact1626) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1628) (dec_false fact1644) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1653, realises902⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1677, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1678, fact1680, fact1682, fact1686, fact1679, fact1681, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1678) (dec_false fact1680) (dec_false fact1682) (dec_false fact1686) (dec_false fact1679) (dec_false fact1681) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_true fact1692) (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_true fact1696) (dec_false fact1697) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1706, realises965⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1195, fact1194, fact1198, fact1193, fact1201, fact1203, fact1205, fact1709, fact1710, fact1714, fact1713, fact1715, fact1718, fact1712, fact1719, fact1215, fact1720, fact1221, fact1721, fact1226, fact1722, fact1224, fact1230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1195) (dec_true fact1194) (dec_true fact1198) (dec_true fact1193) (dec_true fact1201) (dec_true fact1203) (dec_true fact1205) (dec_false fact1709) (dec_false fact1710) (dec_false fact1714) (dec_false fact1713) (dec_false fact1715) (dec_false fact1718) (dec_false fact1712) (dec_false fact1719) (dec_true fact1215) (dec_false fact1720) (dec_false fact1221) (dec_false fact1721) (dec_true fact1226) (dec_true fact1722) (dec_true fact1224) (dec_true fact1230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1232, realises1064⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
