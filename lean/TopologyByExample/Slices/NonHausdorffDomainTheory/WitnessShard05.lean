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
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.JiaDcpo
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
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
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
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp30 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp31 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp33 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp35 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp39 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp42 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp43 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp44 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp46 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp47 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp49 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp51 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp52 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))
private noncomputable abbrev sp54 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp58 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp59 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp60 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp62 := TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp64 := (TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp65 := (TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp68 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp69 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp70 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp71 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp72 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp73 := TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)
private noncomputable abbrev sp74 := TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)
private noncomputable abbrev sp75 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp76 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1676 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1 : ¬(T1Space (sp42)) :=
  propLogic19 _ _ _ Shared00.fact537 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic19 _ _ _ Shared00.fact530 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact3 : ¬(T2Space (sp42)) :=
  propLogic19 _ _ _ Shared00.fact538 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact4 : TopologyByExample.DSpace (sp42) :=
  propLogic66 _ _ _ Shared03.fact1663 Shared03.fact1695 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1671 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1672 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1622 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact8 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic66 _ _ _ Shared03.fact1662 Shared03.fact1696 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1629 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1628 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1626 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact12 : ¬(CompactSpace (sp42)) :=
  propLogic19 _ _ _ Shared02.fact200 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact13 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1627 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact14 : ¬(PrespectralSpace (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1640 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic12 _ _ _ Shared03.fact1687 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic19 _ _ _ Shared02.fact213 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic19 _ _ _ Shared00.fact540 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact18 : ¬(Finite (sp42)) :=
  propLogic19 _ _ _ Shared02.fact207 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact19 : ¬(Countable (sp42)) :=
  propLogic12 _ _ _ Shared01.fact1210 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact20 : ¬(FirstCountableTopology (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1621 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact21 : ¬(SecondCountableTopology (sp42)) :=
  propLogic19 _ _ _ Shared03.fact1667 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact22 : ¬(BaireSpace (sp42)) :=
  propLogic19 _ _ _ Shared00.fact522 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact23 : T0Space (sp42) :=
  propLogic66 _ _ _ Shared03.fact1680 Shared03.fact1703 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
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
private theorem fact27 : ¬(TopologyByExample.TDSpace (sp65)) :=
  have _h52 : Nonempty TopologyByExample.Telophase := condition25
  have _h54 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact24 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact28 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic12 _ _ _ fact27 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact29 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem fact30 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic23 _ _ fact29 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact31 : ¬(T1Space (sp65)) :=
  have _h61 : Nonempty TopologyByExample.Telophase := condition25
  have _h62 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact30 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact32 : ¬(T1Space (sp33)) :=
  propLogic12 _ _ _ fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact33 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem fact34 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic50 _ _ _ fact33 fact29 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact35 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h71 : Nonempty TopologyByExample.Telophase := condition25
  have _h72 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic76 _ _ _ fact35 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact37 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic12 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact38 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic23 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact39 : ¬(T2Space (sp65)) :=
  have _h79 : Nonempty TopologyByExample.Telophase := condition25
  have _h80 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact38 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact40 : ¬(T2Space (sp33)) :=
  propLogic12 _ _ _ fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact41 : ¬(TopologyByExample.DSpace (sp65)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition25
  have _h86 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact29 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact42 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic12 _ _ _ fact41 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact43 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  have _h91 : Nonempty TopologyByExample.Telophase := condition25
  have _h92 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic24 _ _ _ _ _ fact34 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact44 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic12 _ _ _ fact43 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact45 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
private theorem fact46 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem fact47 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic42 _ _ _ fact45 fact46 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact48 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  have _h99 : Nonempty TopologyByExample.Telophase := condition25
  have _h100 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact47 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact49 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic12 _ _ _ fact48 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact50 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact51 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h107 : Nonempty TopologyByExample.Telophase := condition25
  have _h108 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact50 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact52 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic12 _ _ _ fact51 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact53 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
private theorem fact54 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h113 : Nonempty TopologyByExample.Telophase := condition25
  have _h114 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic24 _ _ _ _ _ fact53 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact55 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic12 _ _ _ fact54 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact56 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact57 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact58 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h123 : Nonempty TopologyByExample.Telophase := condition25
  have _h124 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact57 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact59 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic12 _ _ _ fact58 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact60 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h129 : Nonempty TopologyByExample.Telophase := condition25
  have _h130 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact56 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact61 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic12 _ _ _ fact60 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact62 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic17 _ _ _ Shared03.fact1024 fact45 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact63 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic66 _ _ _ Shared03.fact891 fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact64 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem fact65 : ¬(CompactSpace (sp65)) :=
  have _h139 : Nonempty TopologyByExample.Telophase := condition25
  have _h140 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact64 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact66 : ¬(CompactSpace (sp33)) :=
  propLogic12 _ _ _ fact65 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact67 : ¬(LocallyCompactSpace (sp65)) :=
  have _h145 : Nonempty TopologyByExample.Telophase := condition25
  have _h146 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic76 _ _ _ fact46 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact68 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic12 _ _ _ fact67 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact69 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact70 : ¬(PrespectralSpace (sp65)) :=
  have _h153 : Nonempty TopologyByExample.Telophase := condition25
  have _h154 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact69 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact71 : ¬(PrespectralSpace (sp33)) :=
  propLogic12 _ _ _ fact70 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact72 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h159 : Nonempty TopologyByExample.Telophase := condition25
  have _h160 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic16 _ _ _ _ _ Shared03.fact1065 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic12 _ _ _ fact72 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic23 _ _ fact64 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact75 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h167 : Nonempty TopologyByExample.Telophase := condition25
  have _h168 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact74 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact76 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic12 _ _ _ fact75 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact77 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic23 _ _ fact38 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact78 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic42 _ _ _ fact33 fact77 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h177 : Nonempty TopologyByExample.Telophase := condition25
  have _h178 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact78 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact80 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic12 _ _ _ fact79 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact81 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic23 _ _ fact64 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact82 : ¬(Finite (sp65)) :=
  have _h185 : Nonempty TopologyByExample.Telophase := condition25
  have _h186 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact81 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact83 : ¬(Finite (sp33)) :=
  propLogic12 _ _ _ fact82 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact84 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
private theorem fact85 : ¬(Countable (sp65)) :=
  have _h191 : Nonempty TopologyByExample.Telophase := condition25
  have _h192 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic12 _ _ _ fact84 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact86 : ¬(Countable (sp33)) :=
  propLogic12 _ _ _ fact85 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact87 : ¬(FirstCountableTopology (sp33)) :=
  propLogic19 _ _ _ Shared03.fact864 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact88 : ¬(SecondCountableTopology (sp33)) :=
  propLogic19 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact89 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact90 : ¬(BaireSpace (sp65)) :=
  have _h201 : Nonempty TopologyByExample.Telophase := condition25
  have _h202 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic78 _ _ _ _ _ _ _ fact89 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact91 : ¬(BaireSpace (sp33)) :=
  propLogic12 _ _ _ fact90 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact92 : T0Space (sp65) :=
  propLogic17 _ _ _ Shared03.fact1049 fact33 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact93 : T0Space (sp33) :=
  propLogic66 _ _ _ Shared03.fact914 fact92 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact94 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic14 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h213 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition96 : Nonempty (sp42) := by
  have h214 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition95
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h214
  have h212 : Nonempty (sp42) := inferInstance
  exact h212
private theorem fact97 : ¬(T1Space (sp21)) :=
  have _h215 : Nonempty (sp42) := condition96
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h218 : Nonempty (sp42) := condition96
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact99 : ¬(T2Space (sp21)) :=
  have _h221 : Nonempty (sp42) := condition96
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact100 : TopologyByExample.DSpace (sp21) :=
  propLogic18 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic14 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact102 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic14 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact103 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic14 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact104 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic18 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic14 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic14 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact107 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic14 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact108 : CompactSpace (sp21) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact109 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic14 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact110 : ¬(PrespectralSpace (sp21)) :=
  propLogic14 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact111 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic14 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact112 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic14 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h250 : Nonempty (sp42) := condition96
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact114 : ¬(Finite (sp21)) :=
  propLogic14 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact115 : ¬(Countable (sp21)) :=
  propLogic14 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact116 : ¬(FirstCountableTopology (sp21)) :=
  propLogic14 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact117 : ¬(SecondCountableTopology (sp21)) :=
  propLogic14 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact118 : ¬(BaireSpace (sp21)) :=
  propLogic14 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact119 : T0Space (sp21) :=
  propLogic18 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact120 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic14 _ _ fact28 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition121 : Nonempty TopologyByExample.SpecRealSpace := by
  have h268 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (sp33) := by
  have h269 : Nonempty TopologyByExample.SpecRealSpace := condition121
  let : Nonempty TopologyByExample.SpecRealSpace := h269
  have h267 : Nonempty (sp33) := inferInstance
  exact h267
private theorem fact123 : ¬(T1Space (sp14)) :=
  have _h270 : Nonempty (sp33) := condition122
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h273 : Nonempty (sp33) := condition122
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact125 : ¬(T2Space (sp14)) :=
  have _h276 : Nonempty (sp33) := condition122
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact126 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic14 _ _ fact42 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact127 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic14 _ _ fact44 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic14 _ _ fact49 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact129 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic14 _ _ fact52 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic14 _ _ fact55 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic14 _ _ fact59 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic14 _ _ fact61 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact133 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic18 _ _ fact63 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact134 : CompactSpace (sp14) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact135 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic14 _ _ fact68 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact136 : ¬(PrespectralSpace (sp14)) :=
  propLogic14 _ _ fact71 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic14 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic14 _ _ fact76 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h305 : Nonempty (sp33) := condition122
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact140 : ¬(Finite (sp14)) :=
  propLogic14 _ _ fact83 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact141 : ¬(Countable (sp14)) :=
  propLogic14 _ _ fact86 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact142 : ¬(FirstCountableTopology (sp14)) :=
  propLogic14 _ _ fact87 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact143 : ¬(SecondCountableTopology (sp14)) :=
  propLogic14 _ _ fact88 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact144 : ¬(BaireSpace (sp14)) :=
  propLogic14 _ _ fact91 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact145 : T0Space (sp14) :=
  propLogic18 _ _ fact93 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact146 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic12 _ _ _ Shared03.fact1676 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact147 : ¬(T1Space (sp35)) :=
  propLogic19 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact148 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic19 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact149 : ¬(T2Space (sp35)) :=
  propLogic19 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact150 : TopologyByExample.DSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact562 Shared03.fact1663 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact151 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic12 _ _ _ Shared03.fact1671 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact152 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic12 _ _ _ Shared03.fact1672 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact153 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic12 _ _ _ Shared03.fact1622 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact154 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact579 Shared03.fact1662 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact155 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic12 _ _ _ Shared03.fact1629 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact156 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic12 _ _ _ Shared03.fact1628 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact157 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic12 _ _ _ Shared03.fact1626 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact158 : ¬(CompactSpace (sp35)) :=
  propLogic12 _ _ _ Shared02.fact200 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact159 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic12 _ _ _ Shared03.fact1627 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact160 : ¬(PrespectralSpace (sp35)) :=
  propLogic12 _ _ _ Shared03.fact1640 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact161 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact547 Shared02.fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact162 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic19 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic19 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact164 : ¬(Finite (sp35)) :=
  propLogic19 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact165 : ¬(Countable (sp35)) :=
  propLogic19 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact166 : ¬(FirstCountableTopology (sp35)) :=
  propLogic12 _ _ _ Shared03.fact1621 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact167 : ¬(SecondCountableTopology (sp35)) :=
  propLogic19 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact168 : ¬(BaireSpace (sp35)) :=
  propLogic12 _ _ _ Shared00.fact522 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact169 : T0Space (sp35) :=
  propLogic66 _ _ _ Shared03.fact593 Shared03.fact1680 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact170 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic12 _ _ _ fact24 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact171 : ¬(T1Space (sp61)) :=
  propLogic12 _ _ _ fact30 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact172 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic12 _ _ _ fact35 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact173 : ¬(T2Space (sp61)) :=
  propLogic12 _ _ _ fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact174 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic12 _ _ _ fact29 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact175 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic12 _ _ _ fact34 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact176 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic12 _ _ _ fact47 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact177 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic12 _ _ _ fact50 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact178 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic12 _ _ _ fact53 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact179 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic12 _ _ _ fact57 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact180 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic12 _ _ _ fact56 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact181 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic66 _ _ _ Shared03.fact891 fact45 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact182 : ¬(CompactSpace (sp61)) :=
  propLogic12 _ _ _ fact64 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact183 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic12 _ _ _ fact46 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact184 : ¬(PrespectralSpace (sp61)) :=
  propLogic12 _ _ _ fact69 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact185 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem fact186 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic66 _ _ _ Shared02.fact1342 fact185 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact187 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic12 _ _ _ fact74 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact188 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic12 _ _ _ fact78 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact189 : ¬(Finite (sp61)) :=
  propLogic12 _ _ _ fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact190 : ¬(Countable (sp61)) :=
  propLogic12 _ _ _ fact84 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact191 : ¬(FirstCountableTopology (sp61)) :=
  propLogic19 _ _ _ Shared03.fact864 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact192 : ¬(SecondCountableTopology (sp61)) :=
  propLogic19 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact193 : ¬(BaireSpace (sp61)) :=
  propLogic12 _ _ _ fact89 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact194 : T0Space (sp61) :=
  propLogic66 _ _ _ Shared03.fact914 fact33 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact195 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic14 _ _ fact146 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition196 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h420 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition197 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h421 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition196
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h421
  have h419 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition198 : Nonempty (sp35) := by
  have h422 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition197
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h422
  have h418 : Nonempty (sp35) := inferInstance
  exact h418
private theorem fact199 : ¬(T1Space (sp17)) :=
  have _h423 : Nonempty (sp35) := condition198
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact200 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h426 : Nonempty (sp35) := condition198
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact201 : ¬(T2Space (sp17)) :=
  have _h429 : Nonempty (sp35) := condition198
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact202 : TopologyByExample.DSpace (sp17) :=
  propLogic18 _ _ fact150 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact203 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic14 _ _ fact151 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact204 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic14 _ _ fact152 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact205 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic14 _ _ fact153 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact206 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic18 _ _ fact154 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact207 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic14 _ _ fact155 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact208 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic14 _ _ fact156 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact209 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic14 _ _ fact157 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact210 : CompactSpace (sp17) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact211 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic14 _ _ fact159 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact212 : ¬(PrespectralSpace (sp17)) :=
  propLogic14 _ _ fact160 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact213 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic18 _ _ fact161 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact214 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic14 _ _ fact162 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact215 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h458 : Nonempty (sp35) := condition198
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact216 : ¬(Finite (sp17)) :=
  propLogic14 _ _ fact164 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact217 : ¬(Countable (sp17)) :=
  propLogic14 _ _ fact165 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact218 : ¬(FirstCountableTopology (sp17)) :=
  propLogic14 _ _ fact166 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact219 : ¬(SecondCountableTopology (sp17)) :=
  propLogic14 _ _ fact167 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact220 : ¬(BaireSpace (sp17)) :=
  propLogic14 _ _ fact168 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact221 : T0Space (sp17) :=
  propLogic18 _ _ fact169 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact222 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic14 _ _ fact170 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition223 : Nonempty (sp61) := by
  have h476 : Nonempty TopologyByExample.SpecRealSpace := condition121
  let : Nonempty TopologyByExample.SpecRealSpace := h476
  have h475 : Nonempty (sp61) := inferInstance
  exact h475
private theorem fact224 : ¬(T1Space (sp34)) :=
  have _h477 : Nonempty (sp61) := condition223
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact225 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h480 : Nonempty (sp61) := condition223
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact226 : ¬(T2Space (sp34)) :=
  have _h483 : Nonempty (sp61) := condition223
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact227 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic14 _ _ fact174 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact228 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic14 _ _ fact175 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact229 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic14 _ _ fact176 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact230 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic14 _ _ fact177 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact231 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic14 _ _ fact178 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact232 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic14 _ _ fact179 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact233 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic14 _ _ fact180 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact234 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic18 _ _ fact181 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact235 : CompactSpace (sp34) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact236 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic14 _ _ fact183 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact237 : ¬(PrespectralSpace (sp34)) :=
  propLogic14 _ _ fact184 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact238 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic18 _ _ fact186 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact239 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic14 _ _ fact187 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact240 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h512 : Nonempty (sp61) := condition223
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact241 : ¬(Finite (sp34)) :=
  propLogic14 _ _ fact189 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact242 : ¬(Countable (sp34)) :=
  propLogic14 _ _ fact190 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact243 : ¬(FirstCountableTopology (sp34)) :=
  propLogic14 _ _ fact191 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact244 : ¬(SecondCountableTopology (sp34)) :=
  propLogic14 _ _ fact192 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact245 : ¬(BaireSpace (sp34)) :=
  propLogic14 _ _ fact193 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact246 : T0Space (sp34) :=
  propLogic18 _ _ fact194 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact247 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic14 _ _ Shared03.fact1676 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact248 : ¬(T1Space (sp67)) :=
  have _h529 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition95
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact249 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h532 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition95
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact250 : ¬(T2Space (sp67)) :=
  have _h535 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition95
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact251 : TopologyByExample.DSpace (sp67) :=
  propLogic18 _ _ Shared03.fact1663 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact252 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic14 _ _ Shared03.fact1671 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact253 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic14 _ _ Shared03.fact1672 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact254 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic14 _ _ Shared03.fact1622 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic18 _ _ Shared03.fact1662 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic14 _ _ Shared03.fact1629 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic14 _ _ Shared03.fact1628 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic14 _ _ Shared03.fact1626 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : CompactSpace (sp67) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic14 _ _ Shared03.fact1627 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(PrespectralSpace (sp67)) :=
  propLogic14 _ _ Shared03.fact1640 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic18 _ _ Shared02.fact198 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic14 _ _ Shared02.fact213 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h564 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition95
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(Finite (sp67)) :=
  propLogic14 _ _ Shared02.fact207 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : Countable (sp67) :=
  propLogic18 _ _ Shared03.fact1647 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(FirstCountableTopology (sp67)) :=
  propLogic14 _ _ Shared03.fact1621 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(SecondCountableTopology (sp67)) :=
  propLogic14 _ _ Shared03.fact1667 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : ¬(BaireSpace (sp67)) :=
  propLogic14 _ _ Shared00.fact522 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : T0Space (sp67) :=
  propLogic18 _ _ Shared03.fact1680 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact1207 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact272 : ¬(T1Space (sp31)) :=
  propLogic12 _ _ _ Shared00.fact1210 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact273 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact1203 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact274 : ¬(T2Space (sp31)) :=
  propLogic12 _ _ _ Shared00.fact1211 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact275 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact1201 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact276 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact1212 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact277 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact1205 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact278 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic19 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact279 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic19 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact280 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic19 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact281 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic19 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact282 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact283 : ¬(CompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact284 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact285 : ¬(PrespectralSpace (sp31)) :=
  propLogic19 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact286 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact1196 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact287 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic19 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic19 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact289 : ¬(Finite (sp31)) :=
  propLogic19 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact290 : ¬(Countable (sp31)) :=
  propLogic19 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact291 : FirstCountableTopology (sp31) :=
  propLogic66 _ _ _ Shared02.fact875 Shared00.fact1202 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact292 : ¬(SecondCountableTopology (sp31)) :=
  propLogic19 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact293 : ¬(BaireSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact1195 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact294 : T0Space (sp31) :=
  propLogic66 _ _ _ Shared02.fact901 Shared00.fact1208 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact295 : TopologyByExample.TDSpace (sp51) :=
  propLogic66 _ _ _ Shared02.fact897 Shared03.fact1412 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact296 : ¬(T1Space (sp51)) :=
  propLogic12 _ _ _ Shared03.fact1417 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact297 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic12 _ _ _ Shared00.fact1231 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact298 : ¬(T2Space (sp51)) :=
  propLogic12 _ _ _ Shared00.fact1242 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact299 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic12 _ _ _ Shared03.fact1403 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact300 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic12 _ _ _ Shared01.fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact301 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic12 _ _ _ Shared01.fact203 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact302 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic19 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact303 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic19 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact304 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic19 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic19 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact306 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact307 : ¬(CompactSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact309 : ¬(PrespectralSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact310 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic12 _ _ _ Shared01.fact155 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact311 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact312 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : ¬(Finite (sp51)) :=
  propLogic19 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact314 : ¬(Countable (sp51)) :=
  propLogic19 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : FirstCountableTopology (sp51) :=
  propLogic66 _ _ _ Shared02.fact875 Shared03.fact1406 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(SecondCountableTopology (sp51)) :=
  propLogic19 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : ¬(BaireSpace (sp51)) :=
  propLogic12 _ _ _ Shared00.fact1217 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : T0Space (sp51) :=
  propLogic66 _ _ _ Shared02.fact901 Shared03.fact1415 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : TopologyByExample.TDSpace (sp43) :=
  propLogic37 _ _ _ Shared02.fact897 Shared02.fact996 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact320 : ¬(T1Space (sp43)) :=
  propLogic36 _ _ _ Shared02.fact998 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact321 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic36 _ _ _ Shared02.fact990 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact322 : ¬(T2Space (sp43)) :=
  propLogic36 _ _ _ Shared02.fact999 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact323 : TopologyByExample.DSpace (sp43) :=
  propLogic37 _ _ _ Shared02.fact867 Shared02.fact986 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact324 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic36 _ _ _ Shared02.fact1000 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact325 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic36 _ _ _ Shared02.fact995 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact326 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic34 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact327 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic34 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact328 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic34 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact329 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic34 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact330 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic34 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact331 : ¬(CompactSpace (sp43)) :=
  propLogic34 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact332 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic34 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact333 : ¬(PrespectralSpace (sp43)) :=
  propLogic34 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact334 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic36 _ _ _ Shared02.fact981 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact335 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic34 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic34 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact337 : ¬(Finite (sp43)) :=
  propLogic34 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact338 : ¬(Countable (sp43)) :=
  propLogic34 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact339 : FirstCountableTopology (sp43) :=
  propLogic37 _ _ _ Shared02.fact875 Shared02.fact988 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact340 : ¬(SecondCountableTopology (sp43)) :=
  propLogic34 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact341 : ¬(BaireSpace (sp43)) :=
  propLogic36 _ _ _ Shared02.fact979 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact342 : T0Space (sp43) :=
  propLogic37 _ _ _ Shared02.fact901 Shared02.fact997 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact343 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic12 _ _ _ fact27 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact344 : ¬(T1Space (sp44)) :=
  propLogic12 _ _ _ fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact345 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic12 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact346 : ¬(T2Space (sp44)) :=
  propLogic12 _ _ _ fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact347 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic12 _ _ _ fact41 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact348 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic12 _ _ _ fact43 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact349 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic12 _ _ _ fact48 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact350 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic19 _ _ _ Shared01.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact351 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact352 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact353 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact354 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic66 _ _ _ Shared03.fact1396 fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact355 : ¬(CompactSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact356 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic12 _ _ _ fact67 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact357 : ¬(PrespectralSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact358 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic12 _ _ _ fact72 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact359 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact612 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact361 : ¬(Finite (sp44)) :=
  propLogic19 _ _ _ Shared01.fact626 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact362 : ¬(Countable (sp44)) :=
  propLogic19 _ _ _ Shared03.fact1401 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact363 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact364 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic1 _ _ fact363 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact365 : FirstCountableTopology (sp65) :=
  propLogic17 _ _ _ Shared03.fact1043 fact364 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact366 : FirstCountableTopology (sp44) :=
  propLogic66 _ _ _ Shared03.fact1405 fact365 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact367 : ¬(SecondCountableTopology (sp44)) :=
  propLogic19 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact368 : ¬(BaireSpace (sp44)) :=
  propLogic12 _ _ _ fact90 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact369 : T0Space (sp44) :=
  propLogic66 _ _ _ Shared03.fact1414 fact92 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp65)))
private theorem fact370 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic14 _ _ fact271 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition371 : Nonempty TopologyByExample.HalfDisc := by
  have h778 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition372 : Nonempty (sp31) := by
  have h779 : Nonempty TopologyByExample.HalfDisc := condition371
  let : Nonempty TopologyByExample.HalfDisc := h779
  have h777 : Nonempty (sp31) := inferInstance
  exact h777
private theorem fact373 : ¬(T1Space (sp10)) :=
  have _h780 : Nonempty (sp31) := condition372
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h783 : Nonempty (sp31) := condition372
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact375 : ¬(T2Space (sp10)) :=
  have _h786 : Nonempty (sp31) := condition372
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact376 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic14 _ _ fact275 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic14 _ _ fact276 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic14 _ _ fact277 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic14 _ _ fact278 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact380 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic14 _ _ fact279 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic14 _ _ fact280 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic14 _ _ fact281 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact383 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic14 _ _ fact282 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact384 : CompactSpace (sp10) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact385 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic14 _ _ fact284 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact386 : ¬(PrespectralSpace (sp10)) :=
  propLogic14 _ _ fact285 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact387 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic14 _ _ fact286 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic14 _ _ fact287 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h815 : Nonempty (sp31) := condition372
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact390 : ¬(Finite (sp10)) :=
  propLogic14 _ _ fact289 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact391 : ¬(Countable (sp10)) :=
  propLogic14 _ _ fact290 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact392 : FirstCountableTopology (sp10) :=
  propLogic18 _ _ fact291 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact393 : ¬(SecondCountableTopology (sp10)) :=
  propLogic14 _ _ fact292 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact394 : ¬(BaireSpace (sp10)) :=
  propLogic14 _ _ fact293 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact395 : T0Space (sp10) :=
  propLogic18 _ _ fact294 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact396 : TopologyByExample.TDSpace (sp26) :=
  propLogic18 _ _ fact295 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition397 : Nonempty (sp51) := by
  have h833 : Nonempty TopologyByExample.HalfDisc := condition371
  let : Nonempty TopologyByExample.HalfDisc := h833
  have h832 : Nonempty (sp51) := inferInstance
  exact h832
private theorem fact398 : ¬(T1Space (sp26)) :=
  have _h834 : Nonempty (sp51) := condition397
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact399 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h837 : Nonempty (sp51) := condition397
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact400 : ¬(T2Space (sp26)) :=
  have _h840 : Nonempty (sp51) := condition397
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact401 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic14 _ _ fact299 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact402 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic14 _ _ fact300 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact403 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic14 _ _ fact301 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact404 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic14 _ _ fact302 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact405 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic14 _ _ fact303 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact406 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic14 _ _ fact304 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact407 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic14 _ _ fact305 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact408 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic14 _ _ fact306 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact409 : CompactSpace (sp26) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact410 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic14 _ _ fact308 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact411 : ¬(PrespectralSpace (sp26)) :=
  propLogic14 _ _ fact309 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact412 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic14 _ _ fact310 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact413 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic14 _ _ fact311 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact414 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h869 : Nonempty (sp51) := condition397
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact415 : ¬(Finite (sp26)) :=
  propLogic14 _ _ fact313 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact416 : ¬(Countable (sp26)) :=
  propLogic14 _ _ fact314 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact417 : FirstCountableTopology (sp26) :=
  propLogic18 _ _ fact315 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact418 : ¬(SecondCountableTopology (sp26)) :=
  propLogic14 _ _ fact316 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact419 : ¬(BaireSpace (sp26)) :=
  propLogic14 _ _ fact317 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact420 : T0Space (sp26) :=
  propLogic18 _ _ fact318 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact421 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic14 _ _ fact343 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition422 : Nonempty TopologyByExample.LongRay := by
  have h887 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h887
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition423 : Nonempty (sp44) := by
  have h888 : Nonempty TopologyByExample.LongRay := condition422
  let : Nonempty TopologyByExample.LongRay := h888
  have h886 : Nonempty (sp44) := inferInstance
  exact h886
private theorem fact424 : ¬(T1Space (sp23)) :=
  have _h889 : Nonempty (sp44) := condition423
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact425 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h892 : Nonempty (sp44) := condition423
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact426 : ¬(T2Space (sp23)) :=
  have _h895 : Nonempty (sp44) := condition423
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact427 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic14 _ _ fact347 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact428 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic14 _ _ fact348 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact429 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic14 _ _ fact349 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact430 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic14 _ _ fact350 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact431 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic14 _ _ fact351 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact432 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic14 _ _ fact352 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact433 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic14 _ _ fact353 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact434 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic18 _ _ fact354 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact435 : CompactSpace (sp23) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact436 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic14 _ _ fact356 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact437 : ¬(PrespectralSpace (sp23)) :=
  propLogic14 _ _ fact357 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact438 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic14 _ _ fact358 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact439 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic14 _ _ fact359 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact440 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h924 : Nonempty (sp44) := condition423
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact441 : ¬(Finite (sp23)) :=
  propLogic14 _ _ fact361 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact442 : ¬(Countable (sp23)) :=
  propLogic14 _ _ fact362 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact443 : FirstCountableTopology (sp23) :=
  propLogic18 _ _ fact366 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact444 : ¬(SecondCountableTopology (sp23)) :=
  propLogic14 _ _ fact367 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact445 : ¬(BaireSpace (sp23)) :=
  propLogic14 _ _ fact368 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact446 : T0Space (sp23) :=
  propLogic18 _ _ fact369 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact447 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic12 _ _ _ Shared03.fact250 («conditional_rule.sum-t-d» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : ¬(T1Space (sp15)) :=
  propLogic12 _ _ _ Shared01.fact938 («conditional_rule.sum-t1» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact449 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic12 _ _ _ Shared01.fact936 («conditional_rule.sum-kc-space» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact450 : ¬(T2Space (sp15)) :=
  propLogic12 _ _ _ Shared01.fact939 («conditional_rule.sum-t2» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact451 : TopologyByExample.DSpace (sp60) :=
  propLogic17 _ _ _ Shared03.fact632 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact452 : TopologyByExample.DSpace (sp15) :=
  propLogic66 _ _ _ fact451 Shared03.fact220 («conditional_rule.sum-d-space» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact453 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic12 _ _ _ Shared03.fact260 («conditional_rule.sum-well-filtered» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic12 _ _ _ Shared03.fact246 («conditional_rule.sum-sober» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact455 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic12 _ _ _ Shared01.fact368 («conditional_rule.sum-alexandrov» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic12 _ _ _ Shared01.fact417 («conditional_rule.sum-scott» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic12 _ _ _ Shared01.fact375 («conditional_rule.sum-b-space» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic12 _ _ _ Shared01.fact379 («conditional_rule.sum-c-space» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic17 _ _ _ Shared03.fact631 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact460 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic66 _ _ _ fact459 Shared03.fact211 («conditional_rule.sum-core-compact» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact461 : CompactSpace (sp60) :=
  propLogic17 _ _ _ Shared03.fact619 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact462 : CompactSpace (sp15) :=
  propLogic66 _ _ _ fact461 Shared01.fact386 («conditional_rule.sum-compact» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact463 : LocallyCompactSpace (sp60) :=
  propLogic17 _ _ _ Shared03.fact630 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact464 : LocallyCompactSpace (sp15) :=
  propLogic66 _ _ _ fact463 Shared01.fact937 («conditional_rule.sum-locally-compact» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition465 : Nonempty TopologyByExample.Helly.Space := by
  have h976 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h976
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition466 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h978 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h978
private theorem fact467 : ¬(PrespectralSpace (sp60)) :=
  have _h977 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h979 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic19 _ _ _ Shared03.fact627 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact468 : ¬(PrespectralSpace (sp15)) :=
  propLogic19 _ _ _ fact467 («conditional_rule.sum-compact-open-basis» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h984 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h985 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic72 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact470 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic19 _ _ _ fact469 («conditional_rule.sum-coherent» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h990 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h991 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic12 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact472 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic19 _ _ _ fact471 («conditional_rule.sum-noetherian» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic12 _ _ _ Shared01.fact940 («conditional_rule.sum-zero-dimensional» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact474 : ¬(Finite (sp15)) :=
  propLogic12 _ _ _ Shared01.fact404 («conditional_rule.sum-finite» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : ¬(Countable (sp60)) :=
  have _h1000 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h1001 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic12 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact476 : ¬(Countable (sp15)) :=
  propLogic19 _ _ _ fact475 («conditional_rule.sum-countable» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : FirstCountableTopology (sp60) :=
  propLogic17 _ _ _ Shared03.fact635 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact478 : FirstCountableTopology (sp15) :=
  propLogic66 _ _ _ fact477 Shared03.fact230 («conditional_rule.sum-first-countable» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact479 : ¬(SecondCountableTopology (sp60)) :=
  have _h1010 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic21 _ _ Shared03.fact633 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact480 : ¬(SecondCountableTopology (sp15)) :=
  propLogic19 _ _ _ fact479 («conditional_rule.sum-second-countable» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(BaireSpace (sp15)) :=
  propLogic12 _ _ _ Shared01.fact931 («conditional_rule.sum-baire» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : T0Space (sp60) :=
  propLogic17 _ _ _ Shared03.fact639 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact483 : T0Space (sp15) :=
  propLogic66 _ _ _ fact482 Shared03.fact255 («conditional_rule.sum-t0» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : TopologyByExample.TDSpace (sp39) :=
  propLogic37 _ _ _ Shared03.fact616 Shared02.fact996 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact485 : ¬(T1Space (sp39)) :=
  propLogic36 _ _ _ Shared02.fact998 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact486 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic36 _ _ _ Shared02.fact990 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact487 : ¬(T2Space (sp39)) :=
  propLogic36 _ _ _ Shared02.fact999 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact488 : TopologyByExample.DSpace (sp39) :=
  propLogic37 _ _ _ Shared03.fact632 Shared02.fact986 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact489 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic36 _ _ _ Shared02.fact1000 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact490 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic36 _ _ _ Shared02.fact995 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact491 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic34 _ _ _ Shared03.fact615 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact492 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact493 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact618 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact494 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact617 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact495 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic37 _ _ _ Shared03.fact631 Shared02.fact984 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact496 : CompactSpace (sp39) :=
  propLogic37 _ _ _ Shared03.fact619 Shared02.fact982 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact497 : LocallyCompactSpace (sp39) :=
  propLogic37 _ _ _ Shared03.fact630 Shared02.fact991 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact498 : ¬(PrespectralSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact627 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact499 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic36 _ _ _ Shared02.fact981 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact500 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact637 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact501 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic34 _ _ _ Shared03.fact626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact502 : ¬(Finite (sp39)) :=
  propLogic34 _ _ _ Shared03.fact634 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact503 : ¬(Countable (sp39)) :=
  propLogic34 _ _ _ Shared03.fact613 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact504 : FirstCountableTopology (sp39) :=
  propLogic37 _ _ _ Shared03.fact635 Shared02.fact988 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact505 : ¬(SecondCountableTopology (sp39)) :=
  propLogic34 _ _ _ Shared03.fact633 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact506 : ¬(BaireSpace (sp39)) :=
  propLogic36 _ _ _ Shared02.fact979 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact507 : T0Space (sp39) :=
  propLogic37 _ _ _ Shared03.fact639 Shared02.fact997 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact508 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic36 _ _ _ Shared00.fact1022 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(T2Space (sp49)) :=
  propLogic36 _ _ _ Shared00.fact1025 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic36 _ _ _ Shared00.fact738 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic36 _ _ _ Shared00.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic34 _ _ _ Shared03.fact615 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic34 _ _ _ Shared03.fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic34 _ _ _ Shared03.fact618 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic34 _ _ _ Shared03.fact617 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : LocallyCompactSpace (sp49) :=
  propLogic37 _ _ _ Shared03.fact630 Shared00.fact1023 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : ¬(PrespectralSpace (sp49)) :=
  propLogic34 _ _ _ Shared03.fact627 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic36 _ _ _ Shared00.fact696 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact519 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic34 _ _ _ Shared03.fact637 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic34 _ _ _ Shared03.fact626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : ¬(Finite (sp49)) :=
  propLogic34 _ _ _ Shared03.fact634 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : ¬(BaireSpace (sp49)) :=
  propLogic36 _ _ _ Shared00.fact691 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : ¬(TopologyByExample.TDSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact1732 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact524 : ¬(T1Space (sp71)) :=
  propLogic38 _ _ _ Shared02.fact1335 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact525 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact1332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact526 : ¬(T2Space (sp71)) :=
  propLogic38 _ _ _ Shared02.fact1336 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact527 : ¬(TopologyByExample.DSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact755 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact528 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact780 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact529 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact781 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact530 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic35 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact531 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic35 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact532 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic35 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact533 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic35 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact534 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic35 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact535 : ¬(CompactSpace (sp71)) :=
  propLogic35 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact536 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic35 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact537 : ¬(PrespectralSpace (sp71)) :=
  propLogic35 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact538 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic83 _ _ _ Shared02.fact843 Shared03.fact1716 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact539 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic35 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact540 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic35 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact541 : ¬(Finite (sp71)) :=
  propLogic35 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact542 : ¬(Countable (sp71)) :=
  propLogic35 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact543 : FirstCountableTopology (sp71) :=
  propLogic83 _ _ _ Shared02.fact875 Shared03.fact759 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact544 : ¬(SecondCountableTopology (sp71)) :=
  propLogic35 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact545 : ¬(BaireSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact1713 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact546 : T0Space (sp71) :=
  propLogic83 _ _ _ Shared02.fact901 Shared03.fact779 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact547 : TopologyByExample.TDSpace (sp72) :=
  propLogic83 _ _ _ Shared02.fact897 Shared03.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact548 : ¬(T1Space (sp72)) :=
  propLogic38 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact549 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic38 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact550 : ¬(T2Space (sp72)) :=
  propLogic38 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact551 : ¬(TopologyByExample.DSpace (sp72)) :=
  propLogic38 _ _ _ Shared03.fact109 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact552 : ¬(TopologyByExample.WellFilteredSpace (sp72)) :=
  propLogic38 _ _ _ Shared03.fact134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact553 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  propLogic38 _ _ _ Shared03.fact135 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact554 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic35 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact555 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic35 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact556 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic35 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact557 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic35 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact558 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic35 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact559 : ¬(CompactSpace (sp72)) :=
  propLogic35 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact560 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic35 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact561 : ¬(PrespectralSpace (sp72)) :=
  propLogic35 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact562 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic83 _ _ _ Shared02.fact843 Shared03.fact681 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact563 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic35 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact564 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic35 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact565 : ¬(Finite (sp72)) :=
  propLogic35 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact566 : ¬(Countable (sp72)) :=
  propLogic35 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact567 : FirstCountableTopology (sp72) :=
  propLogic83 _ _ _ Shared02.fact875 Shared03.fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact568 : ¬(SecondCountableTopology (sp72)) :=
  propLogic35 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact569 : ¬(BaireSpace (sp72)) :=
  propLogic38 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact570 : T0Space (sp72) :=
  propLogic83 _ _ _ Shared02.fact901 Shared03.fact133 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact571 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic36 _ _ _ Shared03.fact250 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(T1Space (sp54)) :=
  propLogic36 _ _ _ Shared01.fact938 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic36 _ _ _ Shared01.fact936 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : ¬(T2Space (sp54)) :=
  propLogic36 _ _ _ Shared01.fact939 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : TopologyByExample.DSpace (sp54) :=
  propLogic37 _ _ _ Shared02.fact867 Shared03.fact220 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic36 _ _ _ Shared03.fact260 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic36 _ _ _ Shared03.fact246 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic34 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic34 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic34 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic34 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact582 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic34 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : ¬(CompactSpace (sp54)) :=
  propLogic34 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic34 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact585 : ¬(PrespectralSpace (sp54)) :=
  propLogic34 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact586 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic37 _ _ _ Shared02.fact843 Shared01.fact933 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic34 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic34 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : ¬(Finite (sp54)) :=
  propLogic34 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : ¬(Countable (sp54)) :=
  propLogic34 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : FirstCountableTopology (sp54) :=
  propLogic37 _ _ _ Shared02.fact875 Shared03.fact230 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : ¬(SecondCountableTopology (sp54)) :=
  propLogic34 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : ¬(BaireSpace (sp54)) :=
  propLogic36 _ _ _ Shared01.fact931 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : T0Space (sp54) :=
  propLogic37 _ _ _ Shared02.fact901 Shared03.fact255 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : TopologyByExample.TDSpace (sp56) :=
  propLogic83 _ _ _ Shared02.fact897 Shared03.fact745 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact596 : ¬(T1Space (sp56)) :=
  propLogic38 _ _ _ Shared03.fact747 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact597 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic38 _ _ _ Shared03.fact738 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact598 : ¬(T2Space (sp56)) :=
  propLogic38 _ _ _ Shared03.fact748 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact599 : TopologyByExample.DSpace (sp56) :=
  propLogic83 _ _ _ Shared02.fact867 Shared03.fact732 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact600 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic38 _ _ _ Shared03.fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact601 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic38 _ _ _ Shared03.fact743 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact602 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic35 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact603 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic35 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact604 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic35 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact605 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic35 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact606 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic35 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact607 : ¬(CompactSpace (sp56)) :=
  propLogic35 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact608 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic35 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact609 : ¬(PrespectralSpace (sp56)) :=
  propLogic35 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact610 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic83 _ _ _ Shared02.fact843 Shared03.fact728 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact611 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic35 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact612 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic35 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact613 : ¬(Finite (sp56)) :=
  propLogic35 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact614 : ¬(Countable (sp56)) :=
  propLogic35 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact615 : FirstCountableTopology (sp56) :=
  propLogic83 _ _ _ Shared02.fact875 Shared03.fact737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact616 : ¬(SecondCountableTopology (sp56)) :=
  propLogic35 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact617 : ¬(BaireSpace (sp56)) :=
  propLogic38 _ _ _ Shared03.fact725 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact618 : T0Space (sp56) :=
  propLogic83 _ _ _ Shared02.fact901 Shared03.fact746 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact619 : T1Space (sp76) :=
  propLogic66 _ _ _ Shared02.fact866 Shared03.fact217 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact620 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic12 _ _ _ Shared03.fact941 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact621 : ¬(T2Space (sp76)) :=
  propLogic12 _ _ _ Shared03.fact952 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact622 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic12 _ _ _ Shared03.fact956 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact623 : ¬(BaireSpace (sp76)) :=
  propLogic12 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact624 : ¬(TopologyByExample.TDSpace (sp69)) :=
  propLogic12 _ _ _ fact24 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact625 : ¬(T1Space (sp69)) :=
  propLogic12 _ _ _ fact30 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact626 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic12 _ _ _ fact35 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact627 : ¬(T2Space (sp69)) :=
  propLogic12 _ _ _ fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact628 : ¬(TopologyByExample.DSpace (sp69)) :=
  propLogic12 _ _ _ fact29 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact629 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic12 _ _ _ fact34 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact630 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic12 _ _ _ fact47 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact631 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic12 _ _ _ fact50 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact632 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic12 _ _ _ fact53 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact633 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic12 _ _ _ fact57 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact634 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic12 _ _ _ fact56 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact635 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic66 _ _ _ Shared03.fact1396 fact45 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact636 : ¬(CompactSpace (sp69)) :=
  propLogic12 _ _ _ fact64 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact637 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic12 _ _ _ fact46 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact638 : ¬(PrespectralSpace (sp69)) :=
  propLogic12 _ _ _ fact69 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact639 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic66 _ _ _ Shared01.fact617 fact185 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact640 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic12 _ _ _ fact74 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact641 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic12 _ _ _ fact78 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact642 : ¬(Finite (sp69)) :=
  propLogic12 _ _ _ fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact643 : ¬(Countable (sp69)) :=
  propLogic12 _ _ _ fact84 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact644 : FirstCountableTopology (sp69) :=
  propLogic66 _ _ _ Shared03.fact1405 fact364 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact645 : ¬(SecondCountableTopology (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact646 : ¬(BaireSpace (sp69)) :=
  propLogic12 _ _ _ fact89 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact647 : T0Space (sp69) :=
  propLogic66 _ _ _ Shared03.fact1414 fact33 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact648 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic14 _ _ fact523 («conditional_rule.open-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition649 : Nonempty (sp71) := by
  have h1351 : Nonempty TopologyByExample.HalfDisc := condition371
  let : Nonempty TopologyByExample.HalfDisc := h1351
  have h1350 : Nonempty (sp71) := inferInstance
  exact h1350
private theorem fact650 : ¬(T1Space (sp50)) :=
  have _h1352 : Nonempty (sp71) := condition649
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact651 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1355 : Nonempty (sp71) := condition649
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact652 : ¬(T2Space (sp50)) :=
  have _h1358 : Nonempty (sp71) := condition649
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact653 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic14 _ _ fact527 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact654 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic14 _ _ fact528 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact655 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic14 _ _ fact529 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact656 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic14 _ _ fact530 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic14 _ _ fact531 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact658 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic14 _ _ fact532 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact659 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic14 _ _ fact533 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact660 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic14 _ _ fact534 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact661 : CompactSpace (sp50) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact662 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic14 _ _ fact536 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact663 : ¬(PrespectralSpace (sp50)) :=
  propLogic14 _ _ fact537 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact664 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic18 _ _ fact538 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact665 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic14 _ _ fact539 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1387 : Nonempty (sp71) := condition649
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact667 : ¬(Finite (sp50)) :=
  propLogic14 _ _ fact541 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact668 : ¬(Countable (sp50)) :=
  propLogic14 _ _ fact542 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact669 : FirstCountableTopology (sp50) :=
  propLogic18 _ _ fact543 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact670 : ¬(SecondCountableTopology (sp50)) :=
  propLogic14 _ _ fact544 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact671 : ¬(BaireSpace (sp50)) :=
  propLogic14 _ _ fact545 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact672 : T0Space (sp50) :=
  propLogic18 _ _ fact546 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact673 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic14 _ _ fact571 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition674 : Nonempty (sp54) := by
  have h1405 : Nonempty TopologyByExample.HalfDisc := condition371
  let : Nonempty TopologyByExample.HalfDisc := h1405
  have h1404 : Nonempty (sp54) := inferInstance
  exact h1404
private theorem fact675 : ¬(T1Space (sp29)) :=
  have _h1406 : Nonempty (sp54) := condition674
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact676 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1409 : Nonempty (sp54) := condition674
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact677 : ¬(T2Space (sp29)) :=
  have _h1412 : Nonempty (sp54) := condition674
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact678 : TopologyByExample.DSpace (sp29) :=
  propLogic18 _ _ fact575 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact679 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic14 _ _ fact576 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact680 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic14 _ _ fact577 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact681 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic14 _ _ fact578 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact682 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic14 _ _ fact579 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact683 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic14 _ _ fact580 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact684 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic14 _ _ fact581 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact685 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic14 _ _ fact582 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact686 : CompactSpace (sp29) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact687 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic14 _ _ fact584 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact688 : ¬(PrespectralSpace (sp29)) :=
  propLogic14 _ _ fact585 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact689 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic18 _ _ fact586 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact690 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic14 _ _ fact587 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact691 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1441 : Nonempty (sp54) := condition674
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact692 : ¬(Finite (sp29)) :=
  propLogic14 _ _ fact589 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact693 : ¬(Countable (sp29)) :=
  propLogic14 _ _ fact590 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact694 : FirstCountableTopology (sp29) :=
  propLogic18 _ _ fact591 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact695 : ¬(SecondCountableTopology (sp29)) :=
  propLogic14 _ _ fact592 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact696 : ¬(BaireSpace (sp29)) :=
  propLogic14 _ _ fact593 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact697 : T0Space (sp29) :=
  propLogic18 _ _ fact594 («conditional_rule.open-extension-t0» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition698 : Nonempty (sp76) := by
  have h1457 : Nonempty TopologyByExample.HalfDisc := condition371
  let : Nonempty TopologyByExample.HalfDisc := h1457
  have h1456 : Nonempty (sp76) := inferInstance
  exact h1456
private theorem fact699 : ¬(T1Space (sp57)) :=
  have _h1458 : Nonempty (sp76) := condition698
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact700 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1461 : Nonempty (sp76) := condition698
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact701 : ¬(T2Space (sp57)) :=
  have _h1464 : Nonempty (sp76) := condition698
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact702 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1467 : Nonempty (sp76) := condition698
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact703 : ¬(BaireSpace (sp57)) :=
  propLogic14 _ _ fact623 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact704 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic14 _ _ fact624 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition705 : Nonempty (sp69) := by
  have h1475 : Nonempty TopologyByExample.LongRay := condition422
  let : Nonempty TopologyByExample.LongRay := h1475
  have h1474 : Nonempty (sp69) := inferInstance
  exact h1474
private theorem fact706 : ¬(T1Space (sp45)) :=
  have _h1476 : Nonempty (sp69) := condition705
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact707 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1479 : Nonempty (sp69) := condition705
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact708 : ¬(T2Space (sp45)) :=
  have _h1482 : Nonempty (sp69) := condition705
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact709 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic14 _ _ fact628 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact710 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic14 _ _ fact629 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact711 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic14 _ _ fact630 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact712 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic14 _ _ fact631 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact713 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic14 _ _ fact632 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact714 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic14 _ _ fact633 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact715 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic14 _ _ fact634 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact716 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic18 _ _ fact635 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact717 : CompactSpace (sp45) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact718 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic14 _ _ fact637 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact719 : ¬(PrespectralSpace (sp45)) :=
  propLogic14 _ _ fact638 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact720 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic18 _ _ fact639 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact721 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic14 _ _ fact640 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact722 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1511 : Nonempty (sp69) := condition705
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact723 : ¬(Finite (sp45)) :=
  propLogic14 _ _ fact642 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact724 : ¬(Countable (sp45)) :=
  propLogic14 _ _ fact643 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact725 : FirstCountableTopology (sp45) :=
  propLogic18 _ _ fact644 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact726 : ¬(SecondCountableTopology (sp45)) :=
  propLogic14 _ _ fact645 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact727 : ¬(BaireSpace (sp45)) :=
  propLogic14 _ _ fact646 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact728 : T0Space (sp45) :=
  propLogic18 _ _ fact647 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact729 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic36 _ _ _ Shared03.fact250 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact730 : ¬(T1Space (sp52)) :=
  propLogic36 _ _ _ Shared01.fact938 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact731 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic36 _ _ _ Shared01.fact936 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact732 : ¬(T2Space (sp52)) :=
  propLogic36 _ _ _ Shared01.fact939 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact733 : TopologyByExample.DSpace (sp52) :=
  propLogic37 _ _ _ Shared03.fact632 Shared03.fact220 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact734 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic36 _ _ _ Shared03.fact260 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact735 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic36 _ _ _ Shared03.fact246 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact736 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic34 _ _ _ Shared03.fact615 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact737 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic34 _ _ _ Shared03.fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact738 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic34 _ _ _ Shared03.fact618 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact739 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic34 _ _ _ Shared03.fact617 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact740 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic37 _ _ _ Shared03.fact631 Shared03.fact211 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact741 : CompactSpace (sp52) :=
  propLogic37 _ _ _ Shared03.fact619 Shared01.fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact742 : LocallyCompactSpace (sp52) :=
  propLogic37 _ _ _ Shared03.fact630 Shared01.fact937 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(PrespectralSpace (sp52)) :=
  propLogic34 _ _ _ Shared03.fact627 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ Shared03.fact620 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
private theorem fact745 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic37 _ _ _ fact744 Shared01.fact933 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic34 _ _ _ Shared03.fact637 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic34 _ _ _ Shared03.fact626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : ¬(Finite (sp52)) :=
  propLogic34 _ _ _ Shared03.fact634 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(Countable (sp52)) :=
  propLogic34 _ _ _ Shared03.fact613 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : FirstCountableTopology (sp52) :=
  propLogic37 _ _ _ Shared03.fact635 Shared03.fact230 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : ¬(SecondCountableTopology (sp52)) :=
  propLogic34 _ _ _ Shared03.fact633 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : ¬(BaireSpace (sp52)) :=
  propLogic36 _ _ _ Shared01.fact931 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : T0Space (sp52) :=
  propLogic37 _ _ _ Shared03.fact639 Shared03.fact255 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : TopologyByExample.TDSpace (sp75) :=
  propLogic66 _ _ _ Shared03.fact616 Shared03.fact744 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : T1Space (sp75) :=
  propLogic66 _ _ _ Shared03.fact609 Shared03.fact217 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact941 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : ¬(T2Space (sp75)) :=
  propLogic12 _ _ _ Shared03.fact952 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : TopologyByExample.DSpace (sp75) :=
  propLogic66 _ _ _ Shared03.fact632 Shared03.fact218 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact242 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact243 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic12 _ _ _ Shared03.fact716 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact740 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact719 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact718 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic66 _ _ _ Shared03.fact631 Shared03.fact206 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : CompactSpace (sp75) :=
  propLogic66 _ _ _ Shared03.fact619 Shared03.fact931 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : LocallyCompactSpace (sp75) :=
  propLogic66 _ _ _ Shared03.fact630 Shared03.fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : ¬(PrespectralSpace (sp75)) :=
  propLogic19 _ _ _ Shared03.fact627 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic66 _ _ _ fact744 Shared03.fact727 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic19 _ _ _ Shared03.fact637 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact956 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact772 : ¬(Finite (sp75)) :=
  propLogic12 _ _ _ Shared03.fact735 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact773 : ¬(Countable (sp75)) :=
  propLogic19 _ _ _ Shared03.fact613 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : FirstCountableTopology (sp75) :=
  propLogic66 _ _ _ Shared03.fact635 Shared03.fact226 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : ¬(SecondCountableTopology (sp75)) :=
  propLogic19 _ _ _ Shared03.fact633 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : ¬(BaireSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : T0Space (sp75) :=
  propLogic66 _ _ _ Shared03.fact639 Shared03.fact253 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : SecondCountableTopology (sp65) :=
  propLogic17 _ _ _ Shared03.fact1042 fact363 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact779 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic14 _ _ fact27 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition780 : Nonempty (sp65) := by
  have h1629 : Nonempty TopologyByExample.Telophase := condition25
  let : Nonempty TopologyByExample.Telophase := h1629
  have h1630 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1630
  have h1628 : Nonempty (sp65) := inferInstance
  exact h1628
private theorem fact781 : ¬(T1Space (sp41)) :=
  have _h1631 : Nonempty (sp65) := condition780
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact782 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1634 : Nonempty (sp65) := condition780
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact783 : ¬(T2Space (sp41)) :=
  have _h1637 : Nonempty (sp65) := condition780
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact784 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic14 _ _ fact41 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact785 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic14 _ _ fact43 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact786 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic14 _ _ fact48 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact787 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic14 _ _ fact51 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact788 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic14 _ _ fact54 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact789 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic14 _ _ fact58 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact790 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic14 _ _ fact60 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact791 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic18 _ _ fact62 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact792 : CompactSpace (sp41) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact793 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic14 _ _ fact67 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact794 : ¬(PrespectralSpace (sp41)) :=
  propLogic14 _ _ fact70 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact795 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic14 _ _ fact72 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact796 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic14 _ _ fact75 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact797 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1666 : Nonempty (sp65) := condition780
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact798 : ¬(Finite (sp41)) :=
  propLogic14 _ _ fact82 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact799 : ¬(Countable (sp41)) :=
  propLogic14 _ _ fact85 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact800 : FirstCountableTopology (sp41) :=
  propLogic18 _ _ fact365 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact801 : SecondCountableTopology (sp41) :=
  propLogic18 _ _ fact778 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact802 : ¬(BaireSpace (sp41)) :=
  propLogic14 _ _ fact90 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact803 : T0Space (sp41) :=
  propLogic18 _ _ fact92 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact804 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic14 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact805 : ¬(T1Space (sp66)) :=
  have _h1683 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact806 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1686 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact807 : ¬(T2Space (sp66)) :=
  have _h1689 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact808 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic14 _ _ fact29 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact809 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic14 _ _ fact34 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact810 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic14 _ _ fact47 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact811 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic14 _ _ fact50 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact812 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic14 _ _ fact53 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact813 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic14 _ _ fact57 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact814 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic14 _ _ fact56 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact815 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic18 _ _ fact45 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact816 : CompactSpace (sp66) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact817 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic14 _ _ fact46 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact818 : ¬(PrespectralSpace (sp66)) :=
  propLogic14 _ _ fact69 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact819 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic18 _ _ fact185 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact820 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic14 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact821 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1718 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact822 : ¬(Finite (sp66)) :=
  propLogic14 _ _ fact81 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact823 : ¬(Countable (sp66)) :=
  propLogic14 _ _ fact84 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact824 : FirstCountableTopology (sp66) :=
  propLogic18 _ _ fact364 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact825 : SecondCountableTopology (sp66) :=
  propLogic18 _ _ fact363 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact826 : ¬(BaireSpace (sp66)) :=
  propLogic14 _ _ fact89 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact827 : T0Space (sp66) :=
  propLogic18 _ _ fact33 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact828 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic14 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact829 : ¬(T1Space (sp18)) :=
  have _h1735 : Nonempty (sp42) := condition96
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact830 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1738 : Nonempty (sp42) := condition96
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact831 : ¬(T2Space (sp18)) :=
  have _h1741 : Nonempty (sp42) := condition96
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact832 : TopologyByExample.DSpace (sp18) :=
  propLogic18 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact833 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic14 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact834 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic14 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact835 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic13 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact836 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic146 _ _ _ fact8 fact4 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact837 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic14 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact838 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic14 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact839 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic14 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact840 : ¬(CompactSpace (sp18)) :=
  propLogic14 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact841 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic14 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact842 : ¬(PrespectralSpace (sp18)) :=
  propLogic14 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact843 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic14 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact844 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic14 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact845 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1770 : Nonempty (sp42) := condition96
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact846 : ¬(Finite (sp18)) :=
  propLogic14 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact847 : ¬(Countable (sp18)) :=
  propLogic14 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact848 : ¬(FirstCountableTopology (sp18)) :=
  propLogic14 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact849 : ¬(SecondCountableTopology (sp18)) :=
  propLogic14 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact850 : BaireSpace (sp18) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact851 : T0Space (sp18) :=
  propLogic18 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact852 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic14 _ _ fact28 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact853 : ¬(T1Space (sp11)) :=
  have _h1787 : Nonempty (sp33) := condition122
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact854 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h1790 : Nonempty (sp33) := condition122
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact855 : ¬(T2Space (sp11)) :=
  have _h1793 : Nonempty (sp33) := condition122
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact856 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic14 _ _ fact42 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact857 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic14 _ _ fact44 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact858 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic14 _ _ fact49 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact859 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic13 _ _ fact52 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact860 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic25 _ _ _ fact55 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact861 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic14 _ _ fact59 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact862 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic14 _ _ fact61 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact863 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic18 _ _ fact63 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact864 : ¬(CompactSpace (sp11)) :=
  propLogic14 _ _ fact66 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact865 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic14 _ _ fact68 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact866 : ¬(PrespectralSpace (sp11)) :=
  propLogic14 _ _ fact71 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact867 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic14 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact868 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic14 _ _ fact76 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact869 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h1822 : Nonempty (sp33) := condition122
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact870 : ¬(Finite (sp11)) :=
  propLogic14 _ _ fact83 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact871 : ¬(Countable (sp11)) :=
  propLogic14 _ _ fact86 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact872 : ¬(FirstCountableTopology (sp11)) :=
  propLogic14 _ _ fact87 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact873 : ¬(SecondCountableTopology (sp11)) :=
  propLogic14 _ _ fact88 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact874 : BaireSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact875 : T0Space (sp11) :=
  propLogic18 _ _ fact93 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact876 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic27 _ _ fact94 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact877 : ¬(T1Space (sp5)) :=
  propLogic23 _ _ fact876 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp5)))
private theorem fact878 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic27 _ _ fact111 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact879 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic23 _ _ fact878 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact880 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact881 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h1849 : Nonempty (sp42) := condition96
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp42)))
private theorem fact882 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic21 _ _ fact881 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact883 : ¬(T2Space (sp5)) :=
  propLogic31 _ _ _ fact880 fact882 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact884 : TopologyByExample.DSpace (sp5) :=
  propLogic29 _ _ fact100 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact885 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic27 _ _ fact101 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact886 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic27 _ _ fact102 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact887 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic21 _ _ fact103 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact888 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic30 _ _ _ fact104 fact100 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact889 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic27 _ _ fact105 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact890 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic27 _ _ fact106 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact891 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic27 _ _ fact107 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact892 : CompactSpace (sp5) :=
  propLogic29 _ _ fact108 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact893 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic27 _ _ fact109 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact894 : ¬(PrespectralSpace (sp5)) :=
  propLogic27 _ _ fact110 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic27 _ _ fact112 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact896 : LocallyPathConnectedSpace (sp5) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp21)))
private theorem fact897 : LocallyConnectedSpace (sp5) :=
  propLogic1 _ _ fact896 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp5)))
private theorem fact898 : CountablyCompactSpace (sp21) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp42)))
private theorem fact899 : CountablyCompactSpace (sp5) :=
  propLogic29 _ _ fact898 («conditional_rule.closed-extension-countably-compact» (X := (sp21)))
private theorem fact900 : ¬(FirstCountableTopology (sp5)) :=
  propLogic27 _ _ fact116 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact901 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic43 _ _ _ fact899 fact900 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp5)))
private theorem fact902 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic43 _ _ _ fact897 fact901 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp5)))
private theorem fact903 : ¬(Finite (sp5)) :=
  propLogic27 _ _ fact114 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact904 : ¬(Countable (sp5)) :=
  propLogic27 _ _ fact115 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact905 : ¬(SecondCountableTopology (sp5)) :=
  propLogic27 _ _ fact117 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact906 : BaireSpace (sp5) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact907 : T0Space (sp5) :=
  propLogic29 _ _ fact119 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact908 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic27 _ _ fact120 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact909 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic27 _ _ fact126 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact910 : ¬(T1Space (sp2)) :=
  propLogic23 _ _ fact909 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact911 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic27 _ _ fact137 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact912 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic23 _ _ fact911 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact913 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact914 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h1916 : Nonempty (sp33) := condition122
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact915 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic21 _ _ fact914 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact916 : ¬(T2Space (sp2)) :=
  propLogic31 _ _ _ fact913 fact915 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact917 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic27 _ _ fact127 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact918 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic27 _ _ fact128 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact919 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic21 _ _ fact129 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact920 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic122 _ _ _ fact130 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact921 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic27 _ _ fact131 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact922 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic27 _ _ fact132 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact923 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic29 _ _ fact133 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact924 : CompactSpace (sp2) :=
  propLogic29 _ _ fact134 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact925 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic27 _ _ fact135 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact926 : ¬(PrespectralSpace (sp2)) :=
  propLogic27 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact927 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic27 _ _ fact138 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact928 : ¬(TopologyByExample.CountableDimensionalSpace (sp33)) :=
  propLogic19 _ _ _ Shared02.fact1343 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp65)))
private theorem fact929 : ¬(TopologyByExample.CountableDimensionalSpace (sp14)) :=
  propLogic14 _ _ fact928 («conditional_rule.open-extension-countable-dimensional» (X := (sp33)))
private theorem fact930 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic27 _ _ fact929 («conditional_rule.closed-extension-countable-dimensional» (X := (sp14)))
private theorem fact931 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic23 _ _ fact930 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp2)))
private theorem fact932 : ¬(Finite (sp2)) :=
  propLogic27 _ _ fact140 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact933 : ¬(Countable (sp2)) :=
  propLogic27 _ _ fact141 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact934 : ¬(FirstCountableTopology (sp2)) :=
  propLogic27 _ _ fact142 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact935 : ¬(SecondCountableTopology (sp2)) :=
  propLogic27 _ _ fact143 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact936 : BaireSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact937 : T0Space (sp2) :=
  propLogic29 _ _ fact145 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact938 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic14 _ _ fact146 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact939 : ¬(T1Space (sp13)) :=
  have _h1965 : Nonempty (sp35) := condition198
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact940 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1968 : Nonempty (sp35) := condition198
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact941 : ¬(T2Space (sp13)) :=
  have _h1971 : Nonempty (sp35) := condition198
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact942 : TopologyByExample.DSpace (sp13) :=
  propLogic18 _ _ fact150 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact943 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic14 _ _ fact151 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact944 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic14 _ _ fact152 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact945 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic13 _ _ fact153 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact946 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic146 _ _ _ fact154 fact150 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact947 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic14 _ _ fact155 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact948 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic14 _ _ fact156 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact949 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic14 _ _ fact157 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact950 : ¬(CompactSpace (sp13)) :=
  propLogic14 _ _ fact158 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact951 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic14 _ _ fact159 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact952 : ¬(PrespectralSpace (sp13)) :=
  propLogic14 _ _ fact160 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact953 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic18 _ _ fact161 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact954 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic14 _ _ fact162 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact955 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2000 : Nonempty (sp35) := condition198
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact956 : ¬(Finite (sp13)) :=
  propLogic14 _ _ fact164 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact957 : ¬(Countable (sp13)) :=
  propLogic14 _ _ fact165 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact958 : ¬(FirstCountableTopology (sp13)) :=
  propLogic14 _ _ fact166 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact959 : ¬(SecondCountableTopology (sp13)) :=
  propLogic14 _ _ fact167 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact960 : BaireSpace (sp13) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact961 : T0Space (sp13) :=
  propLogic18 _ _ fact169 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact962 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic14 _ _ fact170 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact963 : ¬(T1Space (sp32)) :=
  have _h2017 : Nonempty (sp61) := condition223
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact964 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2020 : Nonempty (sp61) := condition223
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact965 : ¬(T2Space (sp32)) :=
  have _h2023 : Nonempty (sp61) := condition223
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact966 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic14 _ _ fact174 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact967 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic14 _ _ fact175 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact968 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic14 _ _ fact176 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact969 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic13 _ _ fact177 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact970 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic25 _ _ _ fact178 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact971 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic14 _ _ fact179 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact972 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic14 _ _ fact180 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact973 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic18 _ _ fact181 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact974 : ¬(CompactSpace (sp32)) :=
  propLogic14 _ _ fact182 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact975 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic14 _ _ fact183 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact976 : ¬(PrespectralSpace (sp32)) :=
  propLogic14 _ _ fact184 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact977 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic18 _ _ fact186 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact978 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic14 _ _ fact187 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact979 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2052 : Nonempty (sp61) := condition223
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact980 : ¬(Finite (sp32)) :=
  propLogic14 _ _ fact189 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact981 : ¬(Countable (sp32)) :=
  propLogic14 _ _ fact190 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact982 : ¬(FirstCountableTopology (sp32)) :=
  propLogic14 _ _ fact191 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact983 : ¬(SecondCountableTopology (sp32)) :=
  propLogic14 _ _ fact192 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact984 : BaireSpace (sp32) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact985 : T0Space (sp32) :=
  propLogic18 _ _ fact194 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact986 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic27 _ _ fact195 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact987 : ¬(T1Space (sp4)) :=
  propLogic23 _ _ fact986 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact988 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic27 _ _ fact203 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact989 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic2 _ _ fact988 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact990 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact991 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h2079 : Nonempty (sp35) := condition198
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp35)))
private theorem fact992 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic21 _ _ fact991 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact993 : ¬(T2Space (sp4)) :=
  propLogic31 _ _ _ fact990 fact992 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact994 : TopologyByExample.DSpace (sp4) :=
  propLogic29 _ _ fact202 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact995 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic27 _ _ fact204 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact996 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic21 _ _ fact205 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact997 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic30 _ _ _ fact206 fact202 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic27 _ _ fact207 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact999 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic27 _ _ fact208 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1000 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic27 _ _ fact209 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1001 : CompactSpace (sp4) :=
  propLogic29 _ _ fact210 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1002 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic27 _ _ fact211 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1003 : ¬(PrespectralSpace (sp4)) :=
  propLogic27 _ _ fact212 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1004 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic29 _ _ fact213 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1005 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic27 _ _ fact214 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1006 : LocallyPathConnectedSpace (sp4) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp17)))
private theorem fact1007 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ fact1006 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp4)))
private theorem fact1008 : CountablyCompactSpace (sp17) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp35)))
private theorem fact1009 : CountablyCompactSpace (sp4) :=
  propLogic29 _ _ fact1008 («conditional_rule.closed-extension-countably-compact» (X := (sp17)))
private theorem fact1010 : ¬(FirstCountableTopology (sp4)) :=
  propLogic27 _ _ fact218 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1011 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic43 _ _ _ fact1009 fact1010 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp4)))
private theorem fact1012 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic43 _ _ _ fact1007 fact1011 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp4)))
private theorem fact1013 : ¬(Finite (sp4)) :=
  propLogic27 _ _ fact216 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1014 : ¬(Countable (sp4)) :=
  propLogic27 _ _ fact217 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1015 : ¬(SecondCountableTopology (sp4)) :=
  propLogic27 _ _ fact219 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1016 : BaireSpace (sp4) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1017 : T0Space (sp4) :=
  propLogic29 _ _ fact221 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1018 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic27 _ _ fact222 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1019 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic27 _ _ fact227 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1020 : ¬(T1Space (sp12)) :=
  propLogic23 _ _ fact1019 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1021 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic27 _ _ fact228 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1022 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic2 _ _ fact1021 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp12)))
private theorem fact1023 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp34)))
private theorem fact1024 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp34)) :=
  have _h2146 : Nonempty (sp61) := condition223
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact1025 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic21 _ _ fact1024 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp34)))
private theorem fact1026 : ¬(T2Space (sp12)) :=
  propLogic31 _ _ _ fact1023 fact1025 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1027 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic27 _ _ fact229 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1028 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic21 _ _ fact230 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1029 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic122 _ _ _ fact231 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1030 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic27 _ _ fact232 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1031 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic27 _ _ fact233 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1032 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic29 _ _ fact234 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1033 : CompactSpace (sp12) :=
  propLogic29 _ _ fact235 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1034 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic27 _ _ fact236 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1035 : ¬(PrespectralSpace (sp12)) :=
  propLogic27 _ _ fact237 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1036 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic29 _ _ fact238 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1037 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic27 _ _ fact239 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1038 : ¬(TopologyByExample.CountableDimensionalSpace (sp61)) :=
  propLogic19 _ _ _ Shared02.fact1343 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1039 : ¬(TopologyByExample.CountableDimensionalSpace (sp34)) :=
  propLogic14 _ _ fact1038 («conditional_rule.open-extension-countable-dimensional» (X := (sp61)))
private theorem fact1040 : ¬(TopologyByExample.CountableDimensionalSpace (sp12)) :=
  propLogic27 _ _ fact1039 («conditional_rule.closed-extension-countable-dimensional» (X := (sp34)))
private theorem fact1041 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic23 _ _ fact1040 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp12)))
private theorem fact1042 : ¬(Finite (sp12)) :=
  propLogic27 _ _ fact241 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1043 : ¬(Countable (sp12)) :=
  propLogic27 _ _ fact242 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1044 : ¬(FirstCountableTopology (sp12)) :=
  propLogic27 _ _ fact243 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1045 : ¬(SecondCountableTopology (sp12)) :=
  propLogic27 _ _ fact244 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1046 : BaireSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1047 : T0Space (sp12) :=
  propLogic29 _ _ fact246 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1048 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1679 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1049 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2196 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1050 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ (sp30)) := by
  have h2197 : Nonempty TopologyByExample.PosetTwoZeros := condition1049
  let : Nonempty TopologyByExample.PosetTwoZeros := h2197
  have h2195 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ (sp30)) := inferInstance
  exact h2195
private theorem fact1051 : ¬(T1Space (sp0)) :=
  have _h2198 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ (sp30)) := condition1050
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1052 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2201 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ (sp30)) := condition1050
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1053 : ¬(T2Space (sp0)) :=
  have _h2204 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ (sp30)) := condition1050
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1054 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1652 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1055 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1686 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1056 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1675 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1057 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic14 _ _ Shared03.fact1625 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1058 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic18 _ _ Shared03.fact1666 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1059 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1632 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1060 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1638 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1061 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1646 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1062 : CompactSpace (sp0) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1063 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1660 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1064 : ¬(PrespectralSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1643 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1065 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1639 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1066 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic14 _ _ Shared03.fact1661 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1067 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2233 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ (sp30)) := condition1050
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1068 : ¬(Finite (sp0)) :=
  propLogic14 _ _ Shared03.fact1654 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1069 : Countable (sp0) :=
  propLogic18 _ _ Shared03.fact1650 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1070 : ¬(FirstCountableTopology (sp0)) :=
  propLogic14 _ _ Shared03.fact1657 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1071 : ¬(SecondCountableTopology (sp0)) :=
  propLogic14 _ _ Shared03.fact1670 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1072 : BaireSpace (sp0) :=
  propLogic18 _ _ Shared03.fact1635 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1073 : T0Space (sp0) :=
  propLogic18 _ _ Shared03.fact1683 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp30))))
private theorem fact1074 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1075 : T2Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1074 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1076 : T1Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1075 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1077 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1076 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1078 : TopologyByExample.TDSpace (sp68) :=
  propLogic83 _ _ _ Shared02.fact138 fact1077 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1079 : T1Space (sp68) :=
  propLogic83 _ _ _ Shared02.fact137 fact1076 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1080 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1075 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1081 : TopologyByExample.KCSpace (sp68) :=
  propLogic83 _ _ _ Shared02.fact123 fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1082 : T2Space (sp68) :=
  propLogic83 _ _ _ Shared02.fact122 fact1075 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1083 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1076 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1084 : TopologyByExample.DSpace (sp68) :=
  propLogic83 _ _ _ Shared02.fact134 fact1083 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1085 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1080 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1086 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic83 _ _ _ Shared02.fact133 fact1085 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1087 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1075 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1088 : TopologyByExample.SoberSpace (sp68) :=
  propLogic83 _ _ _ Shared02.fact131 fact1087 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1089 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic35 _ _ _ Shared02.fact112 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1090 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic35 _ _ _ Shared02.fact139 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1091 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic35 _ _ _ Shared02.fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1092 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic35 _ _ _ Shared02.fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1093 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic35 _ _ _ Shared02.fact132 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1094 : ¬(CompactSpace (sp68)) :=
  propLogic35 _ _ _ Shared02.fact128 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1095 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic35 _ _ _ Shared02.fact129 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1096 : ¬(PrespectralSpace (sp68)) :=
  propLogic35 _ _ _ Shared02.fact130 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1097 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1080 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1098 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic83 _ _ _ Shared02.fact124 fact1097 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1099 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic35 _ _ _ Shared02.fact136 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1100 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1101 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1100 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1102 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1101 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1103 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic23 _ _ fact1102 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic38 _ _ _ fact1103 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1105 : ¬(Finite (sp68)) :=
  propLogic35 _ _ _ Shared02.fact135 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1106 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1107 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1108 : Countable TopologyByExample.IrregularLattice :=
  propLogic17 _ _ _ fact1106 fact1107 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1109 : Countable (sp68) :=
  propLogic83 _ _ _ Shared02.fact113 fact1108 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1110 : ¬(FirstCountableTopology (sp68)) :=
  propLogic35 _ _ _ Shared02.fact111 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1111 : ¬(SecondCountableTopology (sp68)) :=
  propLogic35 _ _ _ Shared02.fact114 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1112 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1107 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1113 : BaireSpace (sp68) :=
  propLogic83 _ _ _ Shared02.fact118 fact1112 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1114 : T0Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1107 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1115 : T0Space (sp68) :=
  propLogic83 _ _ _ Shared02.fact120 fact1114 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1116 : ¬(T1Space (sp30)) :=
  propLogic12 _ _ _ Shared02.fact227 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1117 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic12 _ _ _ Shared02.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1118 : ¬(T2Space (sp30)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1119 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic66 _ _ _ Shared02.fact618 Shared02.fact199 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1120 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic12 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1122 : ¬(Finite (sp30)) :=
  propLogic12 _ _ _ Shared02.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1123 : TopologyByExample.DSpace (sp63) :=
  propLogic29 _ _ Shared03.fact1663 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1124 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic14 _ _ Shared03.fact1678 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1125 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2343 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1126 : Nonempty (sp30) := by
  have h2344 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1125
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2344
  have h2342 : Nonempty (sp30) := inferInstance
  exact h2342
private theorem fact1127 : ¬(T1Space (sp8)) :=
  have _h2345 : Nonempty (sp30) := condition1126
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact1128 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2348 : Nonempty (sp30) := condition1126
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact1129 : ¬(T2Space (sp8)) :=
  have _h2351 : Nonempty (sp30) := condition1126
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact1130 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic14 _ _ Shared03.fact1651 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact1131 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic14 _ _ Shared03.fact1685 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact1132 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic14 _ _ Shared03.fact1674 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact1133 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic14 _ _ Shared03.fact1624 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact1134 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic18 _ _ Shared03.fact1665 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact1135 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic14 _ _ Shared03.fact1631 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact1136 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic14 _ _ Shared03.fact1637 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact1137 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic14 _ _ Shared03.fact1645 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact1138 : CompactSpace (sp8) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact1139 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic14 _ _ Shared03.fact1659 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact1140 : ¬(PrespectralSpace (sp8)) :=
  propLogic14 _ _ Shared03.fact1642 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact1141 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic18 _ _ fact1119 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact1142 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic14 _ _ fact1120 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact1143 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2380 : Nonempty (sp30) := condition1126
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1144 : ¬(Finite (sp8)) :=
  propLogic14 _ _ fact1122 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact1145 : Countable (sp8) :=
  propLogic18 _ _ Shared03.fact1649 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact1146 : ¬(FirstCountableTopology (sp8)) :=
  propLogic14 _ _ Shared03.fact1656 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact1147 : ¬(SecondCountableTopology (sp8)) :=
  propLogic14 _ _ Shared03.fact1669 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact1148 : BaireSpace (sp8) :=
  propLogic18 _ _ Shared03.fact1634 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact1149 : T0Space (sp8) :=
  propLogic18 _ _ Shared03.fact1682 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact1150 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic27 _ _ fact247 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1151 : ¬(T1Space (sp38)) :=
  propLogic23 _ _ fact1150 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp38)))
private theorem fact1152 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic27 _ _ fact252 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1153 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic2 _ _ fact1152 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp38)))
private theorem fact1154 : TopologyByExample.PathPreconnectedSpace (sp38) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp67)))
private theorem fact1155 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp67)) :=
  have _h2407 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition95
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1156 : ¬(TopologyByExample.ArcConnectedSpace (sp38)) :=
  propLogic21 _ _ fact1155 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp67)))
private theorem fact1157 : ¬(T2Space (sp38)) :=
  propLogic31 _ _ _ fact1154 fact1156 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp38)))
private theorem fact1158 : TopologyByExample.DSpace (sp38) :=
  propLogic29 _ _ fact251 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1159 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic27 _ _ fact253 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1160 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic21 _ _ fact254 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1161 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic30 _ _ _ fact255 fact251 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1162 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic27 _ _ fact256 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1163 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic27 _ _ fact257 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1164 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic27 _ _ fact258 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1165 : CompactSpace (sp38) :=
  propLogic29 _ _ fact259 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1166 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic27 _ _ fact260 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1167 : ¬(PrespectralSpace (sp38)) :=
  propLogic27 _ _ fact261 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1168 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic29 _ _ fact262 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1169 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic27 _ _ fact263 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1170 : LocallyPathConnectedSpace (sp38) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp67)))
private theorem fact1171 : LocallyConnectedSpace (sp38) :=
  propLogic1 _ _ fact1170 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp38)))
private theorem fact1172 : CountablyCompactSpace (sp67) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1173 : CountablyCompactSpace (sp38) :=
  propLogic29 _ _ fact1172 («conditional_rule.closed-extension-countably-compact» (X := (sp67)))
private theorem fact1174 : ¬(FirstCountableTopology (sp38)) :=
  propLogic27 _ _ fact267 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1175 : ¬(PerfectlyNormalSpace (sp38)) :=
  propLogic43 _ _ _ fact1173 fact1174 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp38)))
private theorem fact1176 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic43 _ _ _ fact1171 fact1175 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp38)))
private theorem fact1177 : ¬(Finite (sp38)) :=
  propLogic27 _ _ fact265 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1178 : Countable (sp38) :=
  propLogic29 _ _ fact266 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1179 : ¬(SecondCountableTopology (sp38)) :=
  propLogic27 _ _ fact268 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1180 : BaireSpace (sp38) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1181 : T0Space (sp38) :=
  propLogic29 _ _ fact270 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1182 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic14 _ _ fact271 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact1183 : ¬(T1Space (sp9)) :=
  have _h2462 : Nonempty (sp31) := condition372
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1184 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2465 : Nonempty (sp31) := condition372
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1185 : ¬(T2Space (sp9)) :=
  have _h2468 : Nonempty (sp31) := condition372
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1186 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic14 _ _ fact275 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1187 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic14 _ _ fact276 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1188 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic14 _ _ fact277 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1189 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic13 _ _ fact278 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1190 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic25 _ _ _ fact279 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1191 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic14 _ _ fact280 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1192 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic14 _ _ fact281 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1193 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic14 _ _ fact282 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1194 : ¬(CompactSpace (sp9)) :=
  propLogic14 _ _ fact283 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1195 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic14 _ _ fact284 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1196 : ¬(PrespectralSpace (sp9)) :=
  propLogic14 _ _ fact285 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1197 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic14 _ _ fact286 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic14 _ _ fact287 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2497 : Nonempty (sp31) := condition372
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1200 : ¬(Finite (sp9)) :=
  propLogic14 _ _ fact289 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1201 : ¬(Countable (sp9)) :=
  propLogic14 _ _ fact290 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1202 : FirstCountableTopology (sp9) :=
  propLogic18 _ _ fact291 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1203 : ¬(SecondCountableTopology (sp9)) :=
  propLogic14 _ _ fact292 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1204 : BaireSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1205 : T0Space (sp9) :=
  propLogic18 _ _ fact294 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1206 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic12 _ _ _ Shared03.fact1090 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1207 : ¬(T1Space (sp46)) :=
  propLogic12 _ _ _ Shared03.fact1093 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1208 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic12 _ _ _ Shared03.fact1081 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1209 : ¬(T2Space (sp46)) :=
  propLogic12 _ _ _ Shared03.fact1095 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1210 : TopologyByExample.DSpace (sp46) :=
  propLogic66 _ _ _ Shared02.fact867 Shared03.fact1076 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1211 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic66 _ _ _ Shared00.fact515 Shared03.fact1097 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1212 : TopologyByExample.SoberSpace (sp46) :=
  propLogic66 _ _ _ Shared02.fact855 Shared03.fact1089 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1213 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic19 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1214 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic19 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1215 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic19 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1216 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic19 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1217 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1218 : ¬(CompactSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1219 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1220 : ¬(PrespectralSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1221 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic12 _ _ _ Shared03.fact1066 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1222 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1223 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1224 : ¬(Finite (sp46)) :=
  propLogic19 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1225 : ¬(Countable (sp46)) :=
  propLogic19 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1226 : FirstCountableTopology (sp46) :=
  propLogic66 _ _ _ Shared02.fact875 Shared03.fact1079 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1227 : ¬(SecondCountableTopology (sp46)) :=
  propLogic19 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1228 : BaireSpace (sp46) :=
  propLogic66 _ _ _ Shared00.fact491 Shared03.fact1060 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1229 : T0Space (sp46) :=
  propLogic66 _ _ _ Shared02.fact901 Shared03.fact1091 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1230 : TopologyByExample.TDSpace (sp59) :=
  propLogic6 _ _ _ Shared02.fact897 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1231 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2563 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2563
private theorem fact1232 : ¬(T1Space (sp59)) :=
  have _h2562 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2564 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic38 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1233 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2567 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2568 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic70 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1234 : ¬(T2Space (sp59)) :=
  have _h2571 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2572 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic38 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1235 : TopologyByExample.DSpace (sp59) :=
  propLogic6 _ _ _ Shared02.fact867 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1236 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic6 _ _ _ Shared00.fact515 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1237 : TopologyByExample.SoberSpace (sp59) :=
  propLogic6 _ _ _ Shared02.fact855 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1238 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h2581 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2582 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared00.fact479 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1239 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h2585 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2586 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic39 _ _ _ _ _ Shared00.fact512 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1240 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h2589 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2590 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared00.fact490 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1241 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h2593 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2594 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared00.fact494 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1242 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h2597 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2598 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared02.fact858 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1243 : ¬(CompactSpace (sp59)) :=
  have _h2601 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2602 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared02.fact882 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1244 : ¬(LocallyCompactSpace (sp59)) :=
  have _h2605 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2606 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic67 _ _ _ Shared02.fact857 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1245 : ¬(PrespectralSpace (sp59)) :=
  have _h2609 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2610 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared02.fact852 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1246 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h2613 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2614 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic63 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1247 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h2617 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2618 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared02.fact883 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1248 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2621 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2622 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared02.fact851 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1249 : ¬(Finite (sp59)) :=
  have _h2625 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2626 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared00.fact507 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1250 : ¬(Countable (sp59)) :=
  have _h2629 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2630 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared02.fact863 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1251 : FirstCountableTopology (sp59) :=
  propLogic6 _ _ _ Shared02.fact875 Shared03.fact983 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1252 : ¬(SecondCountableTopology (sp59)) :=
  have _h2635 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic21 _ _ Shared02.fact892 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1253 : BaireSpace (sp59) :=
  have _h2638 : Nonempty TopologyByExample.HalfDisc := condition371
  have _h2639 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic68 _ _ _ _ _ _ _ Shared00.fact491 Shared03.fact962 Shared03.fact966 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1254 : T0Space (sp59) :=
  propLogic6 _ _ _ Shared02.fact901 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1255 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic14 _ _ fact343 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1256 : ¬(T1Space (sp19)) :=
  have _h2646 : Nonempty (sp44) := condition423
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1257 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2649 : Nonempty (sp44) := condition423
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1258 : ¬(T2Space (sp19)) :=
  have _h2652 : Nonempty (sp44) := condition423
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1259 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic14 _ _ fact347 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1260 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic14 _ _ fact348 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1261 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic14 _ _ fact349 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1262 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic13 _ _ fact350 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1263 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic25 _ _ _ fact351 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1264 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic14 _ _ fact352 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1265 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic14 _ _ fact353 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1266 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic18 _ _ fact354 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1267 : ¬(CompactSpace (sp19)) :=
  propLogic14 _ _ fact355 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1268 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic14 _ _ fact356 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1269 : ¬(PrespectralSpace (sp19)) :=
  propLogic14 _ _ fact357 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1270 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic14 _ _ fact358 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1271 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic14 _ _ fact359 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1272 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2681 : Nonempty (sp44) := condition423
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1273 : ¬(Finite (sp19)) :=
  propLogic14 _ _ fact361 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1274 : ¬(Countable (sp19)) :=
  propLogic14 _ _ fact362 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1275 : FirstCountableTopology (sp19) :=
  propLogic18 _ _ fact366 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1276 : ¬(SecondCountableTopology (sp19)) :=
  propLogic14 _ _ fact367 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1277 : BaireSpace (sp19) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1278 : T0Space (sp19) :=
  propLogic18 _ _ fact369 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1279 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic27 _ _ fact370 («conditional_rule.closed-extension-t-d» (X := (sp10)))
private theorem fact1280 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic27 _ _ fact376 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1281 : ¬(T1Space (sp1)) :=
  propLogic23 _ _ fact1280 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1282 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic27 _ _ fact387 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1283 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic23 _ _ fact1282 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1284 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp10)))
private theorem fact1285 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have _h2710 : Nonempty (sp31) := condition372
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp31)))
private theorem fact1286 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic21 _ _ fact1285 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp10)))
private theorem fact1287 : ¬(T2Space (sp1)) :=
  propLogic31 _ _ _ fact1284 fact1286 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1288 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic27 _ _ fact377 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1289 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic27 _ _ fact378 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1290 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic21 _ _ fact379 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1291 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic122 _ _ _ fact380 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1292 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic27 _ _ fact381 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1293 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic27 _ _ fact382 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1294 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic27 _ _ fact383 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1295 : CompactSpace (sp1) :=
  propLogic29 _ _ fact384 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1296 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic27 _ _ fact385 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1297 : ¬(PrespectralSpace (sp1)) :=
  propLogic27 _ _ fact386 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic27 _ _ fact388 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1299 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ fact1284 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1300 : ¬(SecondCountableTopology (sp1)) :=
  propLogic27 _ _ fact393 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1301 : ¬(IndiscreteTopology (sp1)) :=
  propLogic2 _ _ fact1300 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic43 _ _ _ fact1299 fact1301 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1303 : ¬(Finite (sp1)) :=
  propLogic27 _ _ fact390 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1304 : ¬(Countable (sp1)) :=
  propLogic27 _ _ fact391 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1305 : FirstCountableTopology (sp1) :=
  propLogic29 _ _ fact392 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1306 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1307 : T0Space (sp1) :=
  propLogic29 _ _ fact395 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1308 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic14 _ _ fact1206 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1309 : Nonempty (sp46) := by
  have h2758 : Nonempty TopologyByExample.HalfDisc := condition371
  let : Nonempty TopologyByExample.HalfDisc := h2758
  have h2757 : Nonempty (sp46) := inferInstance
  exact h2757
private theorem fact1310 : ¬(T1Space (sp25)) :=
  have _h2759 : Nonempty (sp46) := condition1309
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2762 : Nonempty (sp46) := condition1309
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact1312 : ¬(T2Space (sp25)) :=
  have _h2765 : Nonempty (sp46) := condition1309
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact1313 : TopologyByExample.DSpace (sp25) :=
  propLogic18 _ _ fact1210 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact1314 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic18 _ _ fact1211 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact1315 : TopologyByExample.SoberSpace (sp25) :=
  propLogic18 _ _ fact1212 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact1316 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic14 _ _ fact1213 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact1317 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic14 _ _ fact1214 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact1318 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic14 _ _ fact1215 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact1319 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic14 _ _ fact1216 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact1320 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic14 _ _ fact1217 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact1321 : CompactSpace (sp25) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact1322 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic14 _ _ fact1219 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact1323 : ¬(PrespectralSpace (sp25)) :=
  propLogic14 _ _ fact1220 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact1324 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic14 _ _ fact1221 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact1325 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic14 _ _ fact1222 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact1326 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2794 : Nonempty (sp46) := condition1309
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1327 : ¬(Finite (sp25)) :=
  propLogic14 _ _ fact1224 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact1328 : ¬(Countable (sp25)) :=
  propLogic14 _ _ fact1225 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact1329 : FirstCountableTopology (sp25) :=
  propLogic18 _ _ fact1226 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact1330 : ¬(SecondCountableTopology (sp25)) :=
  propLogic14 _ _ fact1227 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact1331 : BaireSpace (sp25) :=
  propLogic18 _ _ fact1228 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact1332 : T0Space (sp25) :=
  propLogic18 _ _ fact1229 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact1333 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic27 _ _ fact421 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1334 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic27 _ _ fact427 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1335 : ¬(T1Space (sp6)) :=
  propLogic23 _ _ fact1334 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp6)))
private theorem fact1336 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic27 _ _ fact438 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1337 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic23 _ _ fact1336 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp6)))
private theorem fact1338 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp23)))
private theorem fact1339 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp23)) :=
  have _h2823 : Nonempty (sp44) := condition423
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact1340 : ¬(TopologyByExample.ArcConnectedSpace (sp6)) :=
  propLogic21 _ _ fact1339 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp23)))
private theorem fact1341 : ¬(T2Space (sp6)) :=
  propLogic31 _ _ _ fact1338 fact1340 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp6)))
private theorem fact1342 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic27 _ _ fact428 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1343 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic27 _ _ fact429 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic21 _ _ fact430 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1345 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic122 _ _ _ fact431 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1346 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic27 _ _ fact432 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic27 _ _ fact433 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1348 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic29 _ _ fact434 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1349 : CompactSpace (sp6) :=
  propLogic29 _ _ fact435 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1350 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic27 _ _ fact436 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1351 : ¬(PrespectralSpace (sp6)) :=
  propLogic27 _ _ fact437 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic27 _ _ fact439 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1353 : PreconnectedSpace (sp6) :=
  propLogic1 _ _ fact1338 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact1354 : ¬(SecondCountableTopology (sp6)) :=
  propLogic27 _ _ fact444 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1355 : ¬(IndiscreteTopology (sp6)) :=
  propLogic2 _ _ fact1354 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp6)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic43 _ _ _ fact1353 fact1355 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp6)))
private theorem fact1357 : ¬(Finite (sp6)) :=
  propLogic27 _ _ fact441 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1358 : ¬(Countable (sp6)) :=
  propLogic27 _ _ fact442 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1359 : FirstCountableTopology (sp6) :=
  propLogic29 _ _ fact443 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1360 : BaireSpace (sp6) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1361 : T0Space (sp6) :=
  propLogic29 _ _ fact446 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1362 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic14 _ _ fact447 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1363 : Nonempty (sp60) := by
  have h2872 : Nonempty TopologyByExample.Helly.Space := condition465
  let : Nonempty TopologyByExample.Helly.Space := h2872
  have h2873 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2873
  have h2871 : Nonempty (sp60) := inferInstance
  exact h2871
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1364 : Nonempty (sp15) := by
  have h2874 : Nonempty (sp60) := condition1363
  let : Nonempty (sp60) := h2874
  have h2870 : Nonempty (sp15) := inferInstance
  exact h2870
private theorem fact1365 : ¬(T1Space (sp3)) :=
  have _h2875 : Nonempty (sp15) := condition1364
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2878 : Nonempty (sp15) := condition1364
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1367 : ¬(T2Space (sp3)) :=
  have _h2881 : Nonempty (sp15) := condition1364
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1368 : TopologyByExample.DSpace (sp3) :=
  propLogic18 _ _ fact452 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1369 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic14 _ _ fact453 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1370 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic14 _ _ fact454 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1371 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic13 _ _ fact455 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1372 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic25 _ _ _ fact456 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic14 _ _ fact457 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1374 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic14 _ _ fact458 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1375 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic18 _ _ fact460 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1376 : CompactSpace (sp3) :=
  propLogic18 _ _ fact462 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1377 : LocallyCompactSpace (sp3) :=
  propLogic18 _ _ fact464 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1378 : ¬(PrespectralSpace (sp3)) :=
  propLogic14 _ _ fact468 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1379 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic14 _ _ fact470 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1380 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic14 _ _ fact472 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1381 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2910 : Nonempty (sp15) := condition1364
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1382 : ¬(Finite (sp3)) :=
  propLogic14 _ _ fact474 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1383 : ¬(Countable (sp3)) :=
  propLogic14 _ _ fact476 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1384 : FirstCountableTopology (sp3) :=
  propLogic18 _ _ fact478 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1385 : ¬(SecondCountableTopology (sp3)) :=
  propLogic14 _ _ fact480 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1386 : BaireSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1387 : T0Space (sp3) :=
  propLogic18 _ _ fact483 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1388 : TopologyByExample.TDSpace (sp22) :=
  propLogic18 _ _ Shared03.fact1308 («conditional_rule.closed-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1389 : Nonempty (sp49) := by
  have h2928 : Nonempty TopologyByExample.Helly.Space := condition465
  let : Nonempty TopologyByExample.Helly.Space := h2928
  have h2927 : Nonempty (sp49) := inferInstance
  exact h2927
private theorem fact1390 : ¬(T1Space (sp22)) :=
  have _h2929 : Nonempty (sp49) := condition1389
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1391 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2932 : Nonempty (sp49) := condition1389
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1392 : ¬(T2Space (sp22)) :=
  have _h2935 : Nonempty (sp49) := condition1389
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1393 : TopologyByExample.DSpace (sp22) :=
  propLogic18 _ _ Shared03.fact1303 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1394 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic14 _ _ fact510 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1395 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic14 _ _ fact511 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1396 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic13 _ _ fact512 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1397 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic25 _ _ _ fact513 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1398 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic14 _ _ fact514 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1399 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic14 _ _ fact515 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1400 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic18 _ _ Shared03.fact1300 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1401 : CompactSpace (sp22) :=
  propLogic18 _ _ Shared03.fact1298 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1402 : LocallyCompactSpace (sp22) :=
  propLogic18 _ _ fact516 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1403 : ¬(PrespectralSpace (sp22)) :=
  propLogic14 _ _ fact517 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1404 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic14 _ _ fact518 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1405 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic14 _ _ fact519 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1406 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2964 : Nonempty (sp49) := condition1389
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1407 : ¬(Finite (sp22)) :=
  propLogic14 _ _ fact521 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1408 : ¬(Countable (sp22)) :=
  propLogic14 _ _ Shared03.fact1301 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1409 : FirstCountableTopology (sp22) :=
  propLogic18 _ _ Shared03.fact1305 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1410 : ¬(SecondCountableTopology (sp22)) :=
  propLogic14 _ _ Shared03.fact1306 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1411 : BaireSpace (sp22) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1412 : T0Space (sp22) :=
  propLogic18 _ _ Shared03.fact1310 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1413 : TopologyByExample.TDSpace (sp58) :=
  propLogic6 _ _ _ Shared03.fact616 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1414 : ¬(T1Space (sp58)) :=
  have _h2981 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h2982 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic38 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1415 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2985 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h2986 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic70 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1416 : ¬(T2Space (sp58)) :=
  have _h2989 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h2990 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic38 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1417 : TopologyByExample.DSpace (sp58) :=
  propLogic6 _ _ _ Shared03.fact632 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1418 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ Shared03.fact620 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
private theorem fact1419 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic6 _ _ _ fact1418 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1420 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ Shared03.fact608 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
private theorem fact1421 : TopologyByExample.SoberSpace (sp58) :=
  propLogic6 _ _ _ fact1420 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h3003 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3004 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared03.fact615 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1423 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h3007 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3008 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic39 _ _ _ _ _ Shared03.fact638 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1424 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h3011 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3012 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared03.fact618 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1425 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h3015 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3016 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared03.fact617 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1426 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic6 _ _ _ Shared03.fact631 Shared03.fact978 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1427 : CompactSpace (sp58) :=
  propLogic6 _ _ _ Shared03.fact619 Shared03.fact974 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1428 : LocallyCompactSpace (sp58) :=
  propLogic6 _ _ _ Shared03.fact630 Shared03.fact962 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1429 : ¬(PrespectralSpace (sp58)) :=
  have _h3025 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3026 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared03.fact627 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1430 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h3029 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3030 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic63 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1431 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h3033 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3034 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared03.fact637 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1432 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h3037 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3038 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared03.fact626 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1433 : ¬(Finite (sp58)) :=
  have _h3041 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3042 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared03.fact634 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1434 : ¬(Countable (sp58)) :=
  have _h3045 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3046 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic35 _ _ _ Shared03.fact613 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1435 : FirstCountableTopology (sp58) :=
  propLogic6 _ _ _ Shared03.fact635 Shared03.fact983 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1436 : ¬(SecondCountableTopology (sp58)) :=
  have _h3051 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic21 _ _ Shared03.fact633 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1437 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ Shared03.fact619 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact1438 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ _ fact1437 Shared03.fact629 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
private theorem fact1439 : BaireSpace (sp58) :=
  have _h3058 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3059 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1231
  propLogic68 _ _ _ _ _ _ _ fact1438 Shared03.fact962 Shared03.fact966 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1440 : T0Space (sp58) :=
  propLogic6 _ _ _ Shared03.fact639 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1441 : TopologyByExample.TDSpace (sp60) :=
  propLogic17 _ _ _ Shared03.fact616 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1442 : T1Space (sp60) :=
  propLogic17 _ _ _ Shared03.fact609 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1443 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3068 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3069 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic76 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1444 : ¬(T2Space (sp60)) :=
  have _h3072 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3073 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic12 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1445 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic17 _ _ _ fact1418 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1446 : TopologyByExample.SoberSpace (sp60) :=
  propLogic17 _ _ _ fact1420 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1447 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h3080 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3081 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic12 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1448 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h3084 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3085 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic24 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1449 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h3088 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3089 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic12 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1450 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h3092 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3093 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic12 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1451 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3096 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3097 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic12 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1452 : ¬(Finite (sp60)) :=
  have _h3100 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3101 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic12 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1453 : BaireSpace (sp60) :=
  have _h3104 : Nonempty TopologyByExample.Helly.Space := condition465
  have _h3105 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition466
  propLogic71 _ _ _ _ _ _ _ fact1438 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1454 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic14 _ _ fact523 («conditional_rule.closed-extension-t-d» (X := (sp71)))
private theorem fact1455 : ¬(T1Space (sp47)) :=
  have _h3110 : Nonempty (sp71) := condition649
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3113 : Nonempty (sp71) := condition649
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1457 : ¬(T2Space (sp47)) :=
  have _h3116 : Nonempty (sp71) := condition649
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1458 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic14 _ _ fact527 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1459 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic14 _ _ fact528 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1460 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic14 _ _ fact529 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1461 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic13 _ _ fact530 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1462 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic25 _ _ _ fact531 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1463 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic14 _ _ fact532 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1464 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic14 _ _ fact533 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1465 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic14 _ _ fact534 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1466 : ¬(CompactSpace (sp47)) :=
  propLogic14 _ _ fact535 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1467 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic14 _ _ fact536 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1468 : ¬(PrespectralSpace (sp47)) :=
  propLogic14 _ _ fact537 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1469 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic18 _ _ fact538 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1470 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic14 _ _ fact539 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h3145 : Nonempty (sp71) := condition649
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1472 : ¬(Finite (sp47)) :=
  propLogic14 _ _ fact541 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1473 : ¬(Countable (sp47)) :=
  propLogic14 _ _ fact542 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1474 : FirstCountableTopology (sp47) :=
  propLogic18 _ _ fact543 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1475 : ¬(SecondCountableTopology (sp47)) :=
  propLogic14 _ _ fact544 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1476 : BaireSpace (sp47) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1477 : T0Space (sp47) :=
  propLogic18 _ _ fact546 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact1478 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic14 _ _ fact571 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1479 : ¬(T1Space (sp28)) :=
  have _h3162 : Nonempty (sp54) := condition674
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1480 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h3165 : Nonempty (sp54) := condition674
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1481 : ¬(T2Space (sp28)) :=
  have _h3168 : Nonempty (sp54) := condition674
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1482 : TopologyByExample.DSpace (sp28) :=
  propLogic18 _ _ fact575 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1483 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic14 _ _ fact576 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1484 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic14 _ _ fact577 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1485 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic13 _ _ fact578 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1486 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic25 _ _ _ fact579 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1487 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic14 _ _ fact580 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1488 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic14 _ _ fact581 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1489 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic14 _ _ fact582 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1490 : ¬(CompactSpace (sp28)) :=
  propLogic14 _ _ fact583 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1491 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic14 _ _ fact584 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1492 : ¬(PrespectralSpace (sp28)) :=
  propLogic14 _ _ fact585 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1493 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic18 _ _ fact586 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1494 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic14 _ _ fact587 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1495 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h3197 : Nonempty (sp54) := condition674
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1496 : ¬(Finite (sp28)) :=
  propLogic14 _ _ fact589 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1497 : ¬(Countable (sp28)) :=
  propLogic14 _ _ fact590 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1498 : FirstCountableTopology (sp28) :=
  propLogic18 _ _ fact591 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1499 : ¬(SecondCountableTopology (sp28)) :=
  propLogic14 _ _ fact592 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1500 : BaireSpace (sp28) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1501 : T0Space (sp28) :=
  propLogic18 _ _ fact594 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1502 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1503 : ¬(T1Space (sp70)) :=
  propLogic38 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1504 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1505 : ¬(T2Space (sp70)) :=
  propLogic38 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1506 : TopologyByExample.DSpace (sp70) :=
  propLogic83 _ _ _ Shared02.fact867 Shared03.fact219 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1507 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic83 _ _ _ Shared00.fact515 Shared03.fact1059 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1508 : TopologyByExample.SoberSpace (sp70) :=
  propLogic83 _ _ _ Shared02.fact855 Shared03.fact1058 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1509 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic35 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1510 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic35 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1511 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic35 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1512 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic35 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1513 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic35 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1514 : ¬(CompactSpace (sp70)) :=
  propLogic35 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1515 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic35 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1516 : ¬(PrespectralSpace (sp70)) :=
  propLogic35 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1517 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic83 _ _ _ Shared02.fact843 Shared03.fact1423 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1518 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic35 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1519 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic35 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1520 : ¬(Finite (sp70)) :=
  propLogic35 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1521 : ¬(Countable (sp70)) :=
  propLogic35 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1522 : FirstCountableTopology (sp70) :=
  propLogic83 _ _ _ Shared02.fact875 Shared03.fact229 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1523 : ¬(SecondCountableTopology (sp70)) :=
  propLogic35 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1524 : BaireSpace (sp70) :=
  propLogic83 _ _ _ Shared00.fact491 Shared02.fact1487 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1525 : T0Space (sp70) :=
  propLogic83 _ _ _ Shared02.fact901 Shared03.fact254 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1526 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic14 _ _ fact624 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1527 : ¬(T1Space (sp40)) :=
  have _h3262 : Nonempty (sp69) := condition705
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1528 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h3265 : Nonempty (sp69) := condition705
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1529 : ¬(T2Space (sp40)) :=
  have _h3268 : Nonempty (sp69) := condition705
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1530 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic14 _ _ fact628 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1531 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic14 _ _ fact629 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1532 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic14 _ _ fact630 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1533 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic13 _ _ fact631 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1534 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic25 _ _ _ fact632 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1535 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic14 _ _ fact633 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1536 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic14 _ _ fact634 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1537 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic18 _ _ fact635 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1538 : ¬(CompactSpace (sp40)) :=
  propLogic14 _ _ fact636 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1539 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic14 _ _ fact637 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1540 : ¬(PrespectralSpace (sp40)) :=
  propLogic14 _ _ fact638 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1541 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic18 _ _ fact639 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1542 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic14 _ _ fact640 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1543 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h3297 : Nonempty (sp69) := condition705
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1544 : ¬(Finite (sp40)) :=
  propLogic14 _ _ fact642 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1545 : ¬(Countable (sp40)) :=
  propLogic14 _ _ fact643 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1546 : FirstCountableTopology (sp40) :=
  propLogic18 _ _ fact644 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1547 : ¬(SecondCountableTopology (sp40)) :=
  propLogic14 _ _ fact645 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1548 : BaireSpace (sp40) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1549 : T0Space (sp40) :=
  propLogic18 _ _ fact647 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1550 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic27 _ _ fact648 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1551 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic27 _ _ fact653 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1552 : ¬(T1Space (sp24)) :=
  propLogic23 _ _ fact1551 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp24)))
private theorem fact1553 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic27 _ _ fact654 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1554 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic2 _ _ fact1553 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact1555 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp50)))
private theorem fact1556 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp50)) :=
  have _h3326 : Nonempty (sp71) := condition649
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp71)))
private theorem fact1557 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic21 _ _ fact1556 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp50)))
private theorem fact1558 : ¬(T2Space (sp24)) :=
  propLogic31 _ _ _ fact1555 fact1557 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1559 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic27 _ _ fact655 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1560 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic21 _ _ fact656 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1561 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic122 _ _ _ fact657 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1562 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic27 _ _ fact658 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1563 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic27 _ _ fact659 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1564 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic27 _ _ fact660 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1565 : CompactSpace (sp24) :=
  propLogic29 _ _ fact661 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1566 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic27 _ _ fact662 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1567 : ¬(PrespectralSpace (sp24)) :=
  propLogic27 _ _ fact663 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1568 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic29 _ _ fact664 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1569 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic27 _ _ fact665 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1570 : PreconnectedSpace (sp24) :=
  propLogic1 _ _ fact1555 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp24)))
private theorem fact1571 : ¬(SecondCountableTopology (sp24)) :=
  propLogic27 _ _ fact670 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1572 : ¬(IndiscreteTopology (sp24)) :=
  propLogic2 _ _ fact1571 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp24)))
private theorem fact1573 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic43 _ _ _ fact1570 fact1572 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp24)))
private theorem fact1574 : ¬(Finite (sp24)) :=
  propLogic27 _ _ fact667 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1575 : ¬(Countable (sp24)) :=
  propLogic27 _ _ fact668 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1576 : FirstCountableTopology (sp24) :=
  propLogic29 _ _ fact669 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1577 : BaireSpace (sp24) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1578 : T0Space (sp24) :=
  propLogic29 _ _ fact672 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1579 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic27 _ _ fact673 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1580 : ¬(T1Space (sp7)) :=
  propLogic23 _ _ fact1579 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp7)))
private theorem fact1581 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic27 _ _ fact679 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1582 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic2 _ _ fact1581 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp7)))
private theorem fact1583 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp29)))
private theorem fact1584 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp29)) :=
  have _h3383 : Nonempty (sp54) := condition674
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp54)))
private theorem fact1585 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic21 _ _ fact1584 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp29)))
private theorem fact1586 : ¬(T2Space (sp7)) :=
  propLogic31 _ _ _ fact1583 fact1585 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1587 : TopologyByExample.DSpace (sp7) :=
  propLogic29 _ _ fact678 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1588 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic27 _ _ fact680 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1589 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic21 _ _ fact681 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1590 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic122 _ _ _ fact682 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1591 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic27 _ _ fact683 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1592 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic27 _ _ fact684 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1593 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic27 _ _ fact685 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1594 : CompactSpace (sp7) :=
  propLogic29 _ _ fact686 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1595 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic27 _ _ fact687 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1596 : ¬(PrespectralSpace (sp7)) :=
  propLogic27 _ _ fact688 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1597 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic29 _ _ fact689 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1598 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic27 _ _ fact690 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1599 : PreconnectedSpace (sp7) :=
  propLogic1 _ _ fact1583 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact1600 : ¬(SecondCountableTopology (sp7)) :=
  propLogic27 _ _ fact695 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1601 : ¬(IndiscreteTopology (sp7)) :=
  propLogic2 _ _ fact1600 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp7)))
private theorem fact1602 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic43 _ _ _ fact1599 fact1601 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp7)))
private theorem fact1603 : ¬(Finite (sp7)) :=
  propLogic27 _ _ fact692 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1604 : ¬(Countable (sp7)) :=
  propLogic27 _ _ fact693 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1605 : FirstCountableTopology (sp7) :=
  propLogic29 _ _ fact694 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1606 : BaireSpace (sp7) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1607 : T0Space (sp7) :=
  propLogic29 _ _ fact697 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1608 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic14 _ _ fact1502 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1609 : Nonempty (sp70) := by
  have h3433 : Nonempty TopologyByExample.HalfDisc := condition371
  let : Nonempty TopologyByExample.HalfDisc := h3433
  have h3432 : Nonempty (sp70) := inferInstance
  exact h3432
private theorem fact1610 : ¬(T1Space (sp48)) :=
  have _h3434 : Nonempty (sp70) := condition1609
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact1611 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h3437 : Nonempty (sp70) := condition1609
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact1612 : ¬(T2Space (sp48)) :=
  have _h3440 : Nonempty (sp70) := condition1609
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact1613 : TopologyByExample.DSpace (sp48) :=
  propLogic18 _ _ fact1506 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact1614 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic18 _ _ fact1507 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact1615 : TopologyByExample.SoberSpace (sp48) :=
  propLogic18 _ _ fact1508 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact1616 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic14 _ _ fact1509 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact1617 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic14 _ _ fact1510 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact1618 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic14 _ _ fact1511 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact1619 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic14 _ _ fact1512 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact1620 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic14 _ _ fact1513 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact1621 : CompactSpace (sp48) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact1622 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic14 _ _ fact1515 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact1623 : ¬(PrespectralSpace (sp48)) :=
  propLogic14 _ _ fact1516 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact1624 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic18 _ _ fact1517 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact1625 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic14 _ _ fact1518 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact1626 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h3469 : Nonempty (sp70) := condition1609
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1627 : ¬(Finite (sp48)) :=
  propLogic14 _ _ fact1520 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact1628 : ¬(Countable (sp48)) :=
  propLogic14 _ _ fact1521 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact1629 : FirstCountableTopology (sp48) :=
  propLogic18 _ _ fact1522 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact1630 : ¬(SecondCountableTopology (sp48)) :=
  propLogic14 _ _ fact1523 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact1631 : BaireSpace (sp48) :=
  propLogic18 _ _ fact1524 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact1632 : T0Space (sp48) :=
  propLogic18 _ _ fact1525 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact1633 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic27 _ _ fact704 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1634 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic27 _ _ fact709 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1635 : ¬(T1Space (sp20)) :=
  propLogic23 _ _ fact1634 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp20)))
private theorem fact1636 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic27 _ _ fact710 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1637 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic2 _ _ fact1636 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp20)))
private theorem fact1638 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact1639 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h3498 : Nonempty (sp69) := condition705
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp69)))
private theorem fact1640 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic21 _ _ fact1639 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact1641 : ¬(T2Space (sp20)) :=
  propLogic31 _ _ _ fact1638 fact1640 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact1642 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic27 _ _ fact711 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1643 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic21 _ _ fact712 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1644 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic122 _ _ _ fact713 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1645 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic27 _ _ fact714 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1646 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic27 _ _ fact715 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1647 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic29 _ _ fact716 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1648 : CompactSpace (sp20) :=
  propLogic29 _ _ fact717 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1649 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic27 _ _ fact718 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1650 : ¬(PrespectralSpace (sp20)) :=
  propLogic27 _ _ fact719 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1651 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic29 _ _ fact720 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1652 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic27 _ _ fact721 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1653 : PreconnectedSpace (sp20) :=
  propLogic1 _ _ fact1638 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp20)))
private theorem fact1654 : ¬(SecondCountableTopology (sp20)) :=
  propLogic27 _ _ fact726 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1655 : ¬(IndiscreteTopology (sp20)) :=
  propLogic2 _ _ fact1654 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp20)))
private theorem fact1656 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic43 _ _ _ fact1653 fact1655 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp20)))
private theorem fact1657 : ¬(Finite (sp20)) :=
  propLogic27 _ _ fact723 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1658 : ¬(Countable (sp20)) :=
  propLogic27 _ _ fact724 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1659 : FirstCountableTopology (sp20) :=
  propLogic29 _ _ fact725 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1660 : BaireSpace (sp20) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1661 : T0Space (sp20) :=
  propLogic29 _ _ fact728 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1662 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic14 _ _ fact729 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1663 : Nonempty (sp52) := by
  have h3546 : Nonempty TopologyByExample.Helly.Space := condition465
  let : Nonempty TopologyByExample.Helly.Space := h3546
  have h3545 : Nonempty (sp52) := inferInstance
  exact h3545
private theorem fact1664 : ¬(T1Space (sp27)) :=
  have _h3547 : Nonempty (sp52) := condition1663
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1665 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3550 : Nonempty (sp52) := condition1663
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1666 : ¬(T2Space (sp27)) :=
  have _h3553 : Nonempty (sp52) := condition1663
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1667 : TopologyByExample.DSpace (sp27) :=
  propLogic18 _ _ fact733 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1668 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic14 _ _ fact734 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1669 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic14 _ _ fact735 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1670 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic13 _ _ fact736 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1671 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic25 _ _ _ fact737 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1672 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic14 _ _ fact738 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1673 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic14 _ _ fact739 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1674 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic18 _ _ fact740 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1675 : CompactSpace (sp27) :=
  propLogic18 _ _ fact741 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1676 : LocallyCompactSpace (sp27) :=
  propLogic18 _ _ fact742 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1677 : ¬(PrespectralSpace (sp27)) :=
  propLogic14 _ _ fact743 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1678 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic18 _ _ fact745 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1679 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic14 _ _ fact746 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1680 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3582 : Nonempty (sp52) := condition1663
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1681 : ¬(Finite (sp27)) :=
  propLogic14 _ _ fact748 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1682 : ¬(Countable (sp27)) :=
  propLogic14 _ _ fact749 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1683 : FirstCountableTopology (sp27) :=
  propLogic18 _ _ fact750 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1684 : ¬(SecondCountableTopology (sp27)) :=
  propLogic14 _ _ fact751 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1685 : BaireSpace (sp27) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1686 : T0Space (sp27) :=
  propLogic18 _ _ fact753 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1687 : TopologyByExample.TDSpace (sp55) :=
  propLogic18 _ _ fact754 («conditional_rule.closed-extension-t-d» (X := (sp75)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1688 : Nonempty (sp75) := by
  have h3600 : Nonempty TopologyByExample.Helly.Space := condition465
  let : Nonempty TopologyByExample.Helly.Space := h3600
  have h3599 : Nonempty (sp75) := inferInstance
  exact h3599
private theorem fact1689 : ¬(T1Space (sp55)) :=
  have _h3601 : Nonempty (sp75) := condition1688
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp75)))
private theorem fact1690 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3604 : Nonempty (sp75) := condition1688
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp75)))
private theorem fact1691 : ¬(T2Space (sp55)) :=
  have _h3607 : Nonempty (sp75) := condition1688
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp75)))
private theorem fact1692 : TopologyByExample.DSpace (sp55) :=
  propLogic18 _ _ fact758 («conditional_rule.closed-extension-d-space» (X := (sp75)))
private theorem fact1693 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic14 _ _ fact759 («conditional_rule.closed-extension-well-filtered» (X := (sp75)))
private theorem fact1694 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic14 _ _ fact760 («conditional_rule.closed-extension-sober» (X := (sp75)))
private theorem fact1695 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic13 _ _ fact761 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp75)))
private theorem fact1696 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic25 _ _ _ fact762 («conditional_rule.closed-extension-scott» (X := (sp75)))
private theorem fact1697 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic14 _ _ fact763 («conditional_rule.closed-extension-b-space» (X := (sp75)))
private theorem fact1698 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic14 _ _ fact764 («conditional_rule.closed-extension-c-space» (X := (sp75)))
private theorem fact1699 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic18 _ _ fact765 («conditional_rule.closed-extension-core-compact» (X := (sp75)))
private theorem fact1700 : CompactSpace (sp55) :=
  propLogic18 _ _ fact766 («conditional_rule.closed-extension-compact» (X := (sp75)))
private theorem fact1701 : LocallyCompactSpace (sp55) :=
  propLogic18 _ _ fact767 («conditional_rule.closed-extension-locally-compact» (X := (sp75)))
private theorem fact1702 : ¬(PrespectralSpace (sp55)) :=
  propLogic14 _ _ fact768 («conditional_rule.closed-extension-compact-open-basis» (X := (sp75)))
private theorem fact1703 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic18 _ _ fact769 («conditional_rule.closed-extension-coherent» (X := (sp75)))
private theorem fact1704 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic14 _ _ fact770 («conditional_rule.closed-extension-noetherian» (X := (sp75)))
private theorem fact1705 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3636 : Nonempty (sp75) := condition1688
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact1706 : ¬(Finite (sp55)) :=
  propLogic14 _ _ fact772 («conditional_rule.closed-extension-finite» (X := (sp75)))
private theorem fact1707 : ¬(Countable (sp55)) :=
  propLogic14 _ _ fact773 («conditional_rule.closed-extension-countable» (X := (sp75)))
private theorem fact1708 : FirstCountableTopology (sp55) :=
  propLogic18 _ _ fact774 («conditional_rule.closed-extension-first-countable» (X := (sp75)))
private theorem fact1709 : ¬(SecondCountableTopology (sp55)) :=
  propLogic14 _ _ fact775 («conditional_rule.closed-extension-second-countable» (X := (sp75)))
private theorem fact1710 : BaireSpace (sp55) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp75)))
private theorem fact1711 : T0Space (sp55) :=
  propLogic18 _ _ fact777 («conditional_rule.closed-extension-t0» (X := (sp75)))
private theorem fact1712 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic38 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1713 : ¬(T1Space (sp64)) :=
  propLogic38 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1714 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic38 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1715 : ¬(T2Space (sp64)) :=
  propLogic38 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1716 : TopologyByExample.DSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact632 Shared03.fact219 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1717 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic83 _ _ _ fact1418 Shared03.fact1059 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1718 : TopologyByExample.SoberSpace (sp64) :=
  propLogic83 _ _ _ fact1420 Shared03.fact1058 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1719 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic35 _ _ _ Shared03.fact615 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1720 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1721 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact618 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1722 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact617 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1723 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact631 Shared03.fact210 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1724 : CompactSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact619 Shared03.fact286 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1725 : LocallyCompactSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact630 Shared03.fact209 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1726 : ¬(PrespectralSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact627 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1727 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic83 _ _ _ fact744 Shared03.fact1423 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1728 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact637 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1729 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1730 : ¬(Finite (sp64)) :=
  propLogic35 _ _ _ Shared03.fact634 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1731 : ¬(Countable (sp64)) :=
  propLogic35 _ _ _ Shared03.fact613 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1732 : FirstCountableTopology (sp64) :=
  propLogic83 _ _ _ Shared03.fact635 Shared03.fact229 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1733 : ¬(SecondCountableTopology (sp64)) :=
  propLogic35 _ _ _ Shared03.fact633 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1734 : BaireSpace (sp64) :=
  propLogic83 _ _ _ fact1438 Shared02.fact1487 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1735 : T0Space (sp64) :=
  propLogic83 _ _ _ Shared03.fact639 Shared03.fact254 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1736 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic14 _ _ fact27 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1737 : ¬(T1Space (sp36)) :=
  have _h3701 : Nonempty (sp65) := condition780
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1738 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h3704 : Nonempty (sp65) := condition780
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1739 : ¬(T2Space (sp36)) :=
  have _h3707 : Nonempty (sp65) := condition780
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1740 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic14 _ _ fact41 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1741 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic14 _ _ fact43 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1742 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic14 _ _ fact48 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1743 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic13 _ _ fact51 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1744 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic25 _ _ _ fact54 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1745 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic14 _ _ fact58 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1746 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic14 _ _ fact60 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1747 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic18 _ _ fact62 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1748 : ¬(CompactSpace (sp36)) :=
  propLogic14 _ _ fact65 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1749 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic14 _ _ fact67 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1750 : ¬(PrespectralSpace (sp36)) :=
  propLogic14 _ _ fact70 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1751 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic14 _ _ fact72 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1752 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic14 _ _ fact75 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1753 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h3736 : Nonempty (sp65) := condition780
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1754 : ¬(Finite (sp36)) :=
  propLogic14 _ _ fact82 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1755 : ¬(Countable (sp36)) :=
  propLogic14 _ _ fact85 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1756 : FirstCountableTopology (sp36) :=
  propLogic18 _ _ fact365 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1757 : SecondCountableTopology (sp36) :=
  propLogic18 _ _ fact778 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1758 : BaireSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1759 : T0Space (sp36) :=
  propLogic18 _ _ fact92 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1760 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic27 _ _ fact779 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1761 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic27 _ _ fact784 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1762 : ¬(T1Space (sp16)) :=
  propLogic23 _ _ fact1761 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact1763 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic27 _ _ fact795 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1764 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic23 _ _ fact1763 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact1765 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp41)))
private theorem fact1766 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp41)) :=
  have _h3765 : Nonempty (sp65) := condition780
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1767 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic21 _ _ fact1766 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp41)))
private theorem fact1768 : ¬(T2Space (sp16)) :=
  propLogic31 _ _ _ fact1765 fact1767 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact1769 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic27 _ _ fact785 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1770 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic27 _ _ fact786 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1771 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic21 _ _ fact787 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1772 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic122 _ _ _ fact788 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1773 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic27 _ _ fact789 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1774 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic27 _ _ fact790 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1775 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic29 _ _ fact791 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1776 : CompactSpace (sp16) :=
  propLogic29 _ _ fact792 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1777 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic27 _ _ fact793 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1778 : ¬(PrespectralSpace (sp16)) :=
  propLogic27 _ _ fact794 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1779 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic27 _ _ fact796 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1780 : PreconnectedSpace (sp16) :=
  propLogic1 _ _ fact1765 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp16)))
private theorem fact1781 : ¬(IndiscreteTopology (sp16)) :=
  propLogic2 _ _ fact1779 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp16)))
private theorem fact1782 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic43 _ _ _ fact1780 fact1781 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp16)))
private theorem fact1783 : ¬(Finite (sp16)) :=
  propLogic27 _ _ fact798 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1784 : ¬(Countable (sp16)) :=
  propLogic27 _ _ fact799 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1785 : FirstCountableTopology (sp16) :=
  propLogic29 _ _ fact800 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1786 : SecondCountableTopology (sp16) :=
  propLogic29 _ _ fact801 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1787 : BaireSpace (sp16) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1788 : T0Space (sp16) :=
  propLogic29 _ _ fact803 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1789 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic27 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1790 : ¬(T1Space (sp62)) :=
  have _h3812 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1791 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3815 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1792 : ¬(T2Space (sp62)) :=
  have _h3818 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1793 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic27 _ _ fact29 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1794 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic27 _ _ fact34 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1795 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic27 _ _ fact47 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1796 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic21 _ _ fact50 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1797 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic122 _ _ _ fact53 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1798 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic27 _ _ fact57 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1799 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic27 _ _ fact56 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1800 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic29 _ _ fact45 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1801 : ¬(CompactSpace (sp62)) :=
  propLogic27 _ _ fact64 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1802 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic27 _ _ fact46 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1803 : ¬(PrespectralSpace (sp62)) :=
  propLogic27 _ _ fact69 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1804 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic29 _ _ fact185 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1805 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic27 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1806 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3847 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1807 : ¬(Finite (sp62)) :=
  propLogic27 _ _ fact81 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1808 : ¬(Countable (sp62)) :=
  propLogic27 _ _ fact84 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1809 : FirstCountableTopology (sp62) :=
  propLogic29 _ _ fact364 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1810 : SecondCountableTopology (sp62) :=
  propLogic29 _ _ fact363 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1811 : BaireSpace (sp62) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1812 : T0Space (sp62) :=
  propLogic29 _ _ fact33 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1813 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic27 _ _ fact804 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1814 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic27 _ _ fact808 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1815 : ¬(T1Space (sp37)) :=
  propLogic23 _ _ fact1814 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp37)))
private theorem fact1816 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic27 _ _ fact809 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1817 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic2 _ _ fact1816 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp37)))
private theorem fact1818 : TopologyByExample.PathPreconnectedSpace (sp37) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp66)))
private theorem fact1819 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp66)) :=
  have _h3876 : Nonempty TopologyByExample.HofmannLawsonSpace := condition26
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1820 : ¬(TopologyByExample.ArcConnectedSpace (sp37)) :=
  propLogic21 _ _ fact1819 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp66)))
private theorem fact1821 : ¬(T2Space (sp37)) :=
  propLogic31 _ _ _ fact1818 fact1820 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp37)))
private theorem fact1822 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic27 _ _ fact810 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1823 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic21 _ _ fact811 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1824 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic122 _ _ _ fact812 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1825 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic27 _ _ fact813 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1826 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic27 _ _ fact814 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1827 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic29 _ _ fact815 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1828 : CompactSpace (sp37) :=
  propLogic29 _ _ fact816 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1829 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic27 _ _ fact817 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1830 : ¬(PrespectralSpace (sp37)) :=
  propLogic27 _ _ fact818 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1831 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic29 _ _ fact819 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1832 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic27 _ _ fact820 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1833 : PreconnectedSpace (sp37) :=
  propLogic1 _ _ fact1818 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp37)))
private theorem fact1834 : ¬(IndiscreteTopology (sp37)) :=
  propLogic2 _ _ fact1832 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp37)))
private theorem fact1835 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic43 _ _ _ fact1833 fact1834 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp37)))
private theorem fact1836 : ¬(Finite (sp37)) :=
  propLogic27 _ _ fact822 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1837 : ¬(Countable (sp37)) :=
  propLogic27 _ _ fact823 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1838 : FirstCountableTopology (sp37) :=
  propLogic29 _ _ fact824 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1839 : SecondCountableTopology (sp37) :=
  propLogic29 _ _ fact825 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1840 : BaireSpace (sp37) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1841 : T0Space (sp37) :=
  propLogic29 _ _ fact827 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1842 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1106 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1843 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic147 _ _ _ _ fact1075 fact1842 fact1101 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1844 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1843 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1845 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1106 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1846 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic50 _ _ _ fact1075 fact1101 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1847 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1846 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1848 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic52 _ _ _ _ fact1108 fact1845 fact1847 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1849 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1847 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1850 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1849 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1851 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic33 _ _ _ fact1087 fact1847 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1852 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1853 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1852 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1854 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1853 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1855 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1847 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1856 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic23 _ _ fact1854 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1857 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic23 _ _ fact1854 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1858 : TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo := inferInstance
private theorem fact1859 : T0Space TopologyByExample.JiaDcpo := inferInstance
private theorem fact1860 : TopologyByExample.WellFilteredSpace TopologyByExample.JiaDcpo := TopologyByExample.JiaDcpo.wellFilteredSpace
private theorem fact1861 : ¬(TopologyByExample.SoberSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_soberSpace
private theorem fact1862 : ¬(FirstCountableTopology TopologyByExample.JiaDcpo) :=
  propLogic148 _ _ _ _ fact1859 fact1860 fact1861 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1863 : ¬(AlexandrovDiscrete TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact1862 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1864 : ¬(TopologyByExample.TDSpace TopologyByExample.JiaDcpo) :=
  propLogic31 _ _ _ fact1858 fact1863 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1865 : ¬(T1Space TopologyByExample.JiaDcpo) :=
  propLogic23 _ _ fact1864 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1866 : ¬(TopologyByExample.CoherentSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_coherentSpace
private theorem fact1867 : ¬(TopologyByExample.KCSpace TopologyByExample.JiaDcpo) :=
  propLogic23 _ _ fact1866 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1868 : ¬(T2Space TopologyByExample.JiaDcpo) :=
  propLogic23 _ _ fact1861 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1869 : TopologyByExample.DSpace TopologyByExample.JiaDcpo :=
  propLogic6 _ _ _ fact1859 fact1860 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1870 : ¬(BaireSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_baireSpace
private theorem fact1871 : ¬(LocallyCompactSpace TopologyByExample.JiaDcpo) :=
  propLogic44 _ _ _ fact1860 fact1870 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1872 : ¬(TopologyByExample.CSpace TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact1871 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1873 : ¬(TopologyByExample.BSpace TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact1872 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1874 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JiaDcpo) :=
  propLogic129 _ _ _ _ fact1859 fact1860 fact1861 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1875 : ¬(CompactSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_compactSpace
private theorem fact1876 : ¬(PrespectralSpace TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact1871 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1877 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JiaDcpo) :=
  propLogic23 _ _ fact1875 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1878 : PreirreducibleSpace TopologyByExample.JiaDcpo := inferInstance
private theorem fact1879 : TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo :=
  propLogic0 _ _ fact1878 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1880 : ¬(IndiscreteTopology TopologyByExample.JiaDcpo) :=
  propLogic23 _ _ fact1875 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1881 : ¬(CompletelyRegularSpace TopologyByExample.JiaDcpo) :=
  propLogic33 _ _ _ fact1879 fact1880 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1882 : ¬(ZeroDimensionalSpace TopologyByExample.JiaDcpo) :=
  propLogic23 _ _ fact1881 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1883 : ¬(Finite TopologyByExample.JiaDcpo) :=
  propLogic23 _ _ fact1875 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1884 : Countable TopologyByExample.JiaDcpo := inferInstance
private theorem fact1885 : ¬(SecondCountableTopology TopologyByExample.JiaDcpo) :=
  propLogic23 _ _ fact1862 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1886 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic14 _ _ fact1864 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JiaDcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1887 : Nonempty TopologyByExample.JiaDcpo := by
  have h3991 : Nonempty TopologyByExample.JiaDcpo := inferInstance
  exact h3991
private theorem fact1888 : ¬(T1Space (sp74)) :=
  have _h3992 : Nonempty TopologyByExample.JiaDcpo := condition1887
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1889 : ¬(TopologyByExample.KCSpace (sp74)) :=
  have _h3995 : Nonempty TopologyByExample.JiaDcpo := condition1887
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1890 : ¬(T2Space (sp74)) :=
  have _h3998 : Nonempty TopologyByExample.JiaDcpo := condition1887
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1891 : TopologyByExample.DSpace (sp74) :=
  propLogic18 _ _ fact1869 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1892 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic18 _ _ fact1860 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1893 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic14 _ _ fact1861 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1894 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic14 _ _ fact1863 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1895 : TopologyByExample.ScottTopologySpace (sp74) :=
  propLogic18 _ _ fact1858 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1896 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic14 _ _ fact1873 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1897 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic14 _ _ fact1872 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1898 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic14 _ _ fact1874 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1899 : CompactSpace (sp74) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1900 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic14 _ _ fact1871 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1901 : ¬(PrespectralSpace (sp74)) :=
  propLogic14 _ _ fact1876 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1902 : ¬(TopologyByExample.CoherentSpace (sp74)) :=
  propLogic14 _ _ fact1866 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1903 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic14 _ _ fact1877 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1904 : ¬(ZeroDimensionalSpace (sp74)) :=
  have _h4027 : Nonempty TopologyByExample.JiaDcpo := condition1887
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1905 : ¬(Finite (sp74)) :=
  propLogic14 _ _ fact1883 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1906 : Countable (sp74) :=
  propLogic18 _ _ fact1884 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1907 : ¬(FirstCountableTopology (sp74)) :=
  propLogic14 _ _ fact1862 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1908 : ¬(SecondCountableTopology (sp74)) :=
  propLogic14 _ _ fact1885 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1909 : ¬(BaireSpace (sp74)) :=
  propLogic14 _ _ fact1870 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1910 : T0Space (sp74) :=
  propLogic18 _ _ fact1859 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1911 : ¬(TopologyByExample.TDSpace (sp73)) :=
  propLogic27 _ _ fact1864 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1912 : ¬(T1Space (sp73)) :=
  have _h4044 : Nonempty TopologyByExample.JiaDcpo := condition1887
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1913 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h4047 : Nonempty TopologyByExample.JiaDcpo := condition1887
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1914 : ¬(T2Space (sp73)) :=
  have _h4050 : Nonempty TopologyByExample.JiaDcpo := condition1887
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1915 : TopologyByExample.DSpace (sp73) :=
  propLogic29 _ _ fact1869 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1916 : TopologyByExample.WellFilteredSpace (sp73) :=
  propLogic29 _ _ fact1860 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1917 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic27 _ _ fact1861 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1918 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic21 _ _ fact1863 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1919 : TopologyByExample.ScottTopologySpace (sp73) :=
  propLogic30 _ _ _ fact1858 fact1869 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1920 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic27 _ _ fact1873 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1921 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic27 _ _ fact1872 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1922 : ¬(TopologyByExample.CoreCompactSpace (sp73)) :=
  propLogic27 _ _ fact1874 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1923 : ¬(CompactSpace (sp73)) :=
  propLogic27 _ _ fact1875 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1924 : ¬(LocallyCompactSpace (sp73)) :=
  propLogic27 _ _ fact1871 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1925 : ¬(PrespectralSpace (sp73)) :=
  propLogic27 _ _ fact1876 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1926 : ¬(TopologyByExample.CoherentSpace (sp73)) :=
  propLogic27 _ _ fact1866 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1927 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic27 _ _ fact1877 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1928 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h4079 : Nonempty TopologyByExample.JiaDcpo := condition1887
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1929 : ¬(Finite (sp73)) :=
  propLogic27 _ _ fact1883 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1930 : Countable (sp73) :=
  propLogic29 _ _ fact1884 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1931 : ¬(FirstCountableTopology (sp73)) :=
  propLogic27 _ _ fact1862 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1932 : ¬(SecondCountableTopology (sp73)) :=
  propLogic27 _ _ fact1885 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1933 : BaireSpace (sp73) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1934 : T0Space (sp73) :=
  propLogic29 _ _ fact1859 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1935 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic14 _ _ fact1911 («conditional_rule.open-extension-t-d» (X := (sp73)))
private theorem fact1936 : ¬(T1Space (sp53)) :=
  propLogic23 _ _ fact1935 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp53)))
private theorem fact1937 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic14 _ _ fact1926 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact1938 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic23 _ _ fact1937 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp53)))
private theorem fact1939 : LocallyPathConnectedSpace (sp73) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1940 : LocallyPathConnectedSpace (sp53) :=
  propLogic18 _ _ fact1939 («conditional_rule.open-extension-locally-path-connected» (X := (sp73)))
private theorem fact1941 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp73)) :=
  have _h4108 : Nonempty TopologyByExample.JiaDcpo := condition1887
  propLogic22 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.JiaDcpo)))
private theorem fact1942 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp53)) :=
  propLogic149 _ _ _ fact1941 («conditional_rule.open-extension-locally-arc-connected» (X := (sp73)))
private theorem fact1943 : ¬(T2Space (sp53)) :=
  propLogic31 _ _ _ fact1940 fact1942 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (sp53)))
private theorem fact1944 : TopologyByExample.DSpace (sp53) :=
  propLogic18 _ _ fact1915 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact1945 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic18 _ _ fact1916 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact1946 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic14 _ _ fact1917 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact1947 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic14 _ _ fact1918 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact1948 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic18 _ _ fact1919 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact1949 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic14 _ _ fact1920 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact1950 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic14 _ _ fact1921 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact1951 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic14 _ _ fact1922 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact1952 : CompactSpace (sp53) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact1953 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic14 _ _ fact1924 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact1954 : ¬(PrespectralSpace (sp53)) :=
  propLogic14 _ _ fact1925 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact1955 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic14 _ _ fact1927 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact1956 : LocallyConnectedSpace (sp73) :=
  propLogic1 _ _ fact1939 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp73)))
private theorem fact1957 : LocallyConnectedSpace (sp53) :=
  propLogic18 _ _ fact1956 («conditional_rule.open-extension-locally-connected» (X := (sp73)))
private theorem fact1958 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic50 _ _ _ fact1957 fact1947 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp53)))
private theorem fact1959 : ¬(Finite (sp53)) :=
  propLogic14 _ _ fact1929 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact1960 : Countable (sp53) :=
  propLogic18 _ _ fact1930 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact1961 : ¬(FirstCountableTopology (sp53)) :=
  propLogic14 _ _ fact1931 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact1962 : ¬(SecondCountableTopology (sp53)) :=
  propLogic14 _ _ fact1932 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact1963 : BaireSpace (sp53) :=
  propLogic18 _ _ fact1933 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact1964 : T0Space (sp53) :=
  propLogic18 _ _ fact1934 («conditional_rule.open-extension-t0» (X := (sp73)))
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
theorem witness13 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact28, fact32, fact37, fact40, fact42, fact44, fact49, fact52, fact55, fact59, fact61, fact63, fact66, fact68, fact71, fact73, fact76, fact80, fact83, fact86, fact87, fact88, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (2048 : Nat).testBit i.val) :=
  Core.mk_realises 2048 (dec_false fact28) (dec_false fact32) (dec_false fact37) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact49) (dec_false fact52) (dec_false fact55) (dec_false fact59) (dec_false fact61) (dec_true fact63) (dec_false fact66) (dec_false fact68) (dec_false fact71) (dec_false fact73) (dec_false fact76) (dec_false fact80) (dec_false fact83) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact93, realises13⟩
-- 00001000100010000000000: open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact94, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4368 : Nat).testBit i.val) :=
  Core.mk_realises 4368 (dec_false fact94) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_true fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact119, realises25⟩
-- 00000000000110000000000: open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact120, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (6144 : Nat).testBit i.val) :=
  Core.mk_realises 6144 (dec_false fact120) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact145, realises26⟩
-- 00001000100000010000000: sum(either-or, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33040 : Nat).testBit i.val) :=
  Core.mk_realises 33040 (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact169, realises74⟩
-- 00000000000100010000000: sum(spec-reals, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (34816 : Nat).testBit i.val) :=
  Core.mk_realises 34816 (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (34816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact194, realises75⟩
-- 00001000100010010000000: open-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact195, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37136 : Nat).testBit i.val) :=
  Core.mk_realises 37136 (dec_false fact195) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact221, realises88⟩
-- 00000000000110010000000: open-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact222, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (38912 : Nat).testBit i.val) :=
  Core.mk_realises 38912 (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (38912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact246, realises89⟩
-- 00001000100000010001000: johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared03.fact1676, Shared00.fact537, Shared00.fact530, Shared00.fact538, Shared03.fact1663, Shared03.fact1671, Shared03.fact1672, Shared03.fact1622, Shared03.fact1662, Shared03.fact1629, Shared03.fact1628, Shared03.fact1626, Shared02.fact200, Shared03.fact1627, Shared03.fact1640, Shared02.fact198, Shared02.fact213, Shared00.fact540, Shared02.fact207, Shared03.fact1647, Shared03.fact1621, Shared03.fact1667, Shared00.fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared03.fact1676) (dec_false Shared00.fact537) (dec_false Shared00.fact530) (dec_false Shared00.fact538) (dec_true Shared03.fact1663) (dec_false Shared03.fact1671) (dec_false Shared03.fact1672) (dec_false Shared03.fact1622) (dec_true Shared03.fact1662) (dec_false Shared03.fact1629) (dec_false Shared03.fact1628) (dec_false Shared03.fact1626) (dec_false Shared02.fact200) (dec_false Shared03.fact1627) (dec_false Shared03.fact1640) (dec_true Shared02.fact198) (dec_false Shared02.fact213) (dec_false Shared00.fact540) (dec_false Shared02.fact207) (dec_true Shared03.fact1647) (dec_false Shared03.fact1621) (dec_false Shared03.fact1667) (dec_false Shared00.fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared03.fact1680, realises181⟩
-- 00001000100010010001000: open-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (561424 : Nat).testBit i.val) :=
  Core.mk_realises 561424 (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact270, realises194⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact294, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact318, realises212⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact342, realises214⟩
-- 00000000000100000000100: sum(long-ray, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact366, fact367, fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact366) (dec_false fact367) (dec_false fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact369, realises219⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact370, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact370) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact395, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact396, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact396) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact420, realises221⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact421, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false fact421) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_false fact444) (dec_false fact445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact446, realises226⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact447, fact448, fact449, fact450, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact460, fact462, fact464, fact468, fact470, fact472, fact473, fact474, fact476, fact478, fact480, fact481⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact460) (dec_true fact462) (dec_true fact464) (dec_false fact468) (dec_false fact470) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact476) (dec_true fact478) (dec_false fact480) (dec_false fact481)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact483, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_true fact495) (dec_true fact496) (dec_true fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_false fact505) (dec_false fact506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact507, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared03.fact1308, Shared03.fact1312, fact508, fact509, Shared03.fact1303, fact510, fact511, fact512, fact513, fact514, fact515, Shared03.fact1300, Shared03.fact1298, fact516, fact517, fact518, fact519, fact520, fact521, Shared03.fact1301, Shared03.fact1305, Shared03.fact1306, fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true Shared03.fact1308) (dec_true Shared03.fact1312) (dec_false fact508) (dec_false fact509) (dec_true Shared03.fact1303) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_true Shared03.fact1300) (dec_true Shared03.fact1298) (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false Shared03.fact1301) (dec_true Shared03.fact1305) (dec_false Shared03.fact1306) (dec_false fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared03.fact1310, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_true fact543) (dec_false fact544) (dec_false fact545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact546, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_true fact567) (dec_false fact568) (dec_false fact569)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact570, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_true fact591) (dec_false fact592) (dec_false fact593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact594, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_true fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_true fact615) (dec_false fact616) (dec_false fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact618, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨Shared02.fact899, fact619, fact620, fact621, Shared02.fact868, Shared02.fact904, Shared02.fact895, Shared02.fact828, Shared02.fact887, Shared02.fact834, Shared02.fact836, Shared02.fact859, Shared01.fact1378, Shared02.fact878, Shared02.fact853, Shared02.fact845, Shared02.fact884, fact622, Shared02.fact873, Shared02.fact864, Shared02.fact876, Shared02.fact893, fact623⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true Shared02.fact899) (dec_true fact619) (dec_false fact620) (dec_false fact621) (dec_true Shared02.fact868) (dec_false Shared02.fact904) (dec_false Shared02.fact895) (dec_false Shared02.fact828) (dec_false Shared02.fact887) (dec_false Shared02.fact834) (dec_false Shared02.fact836) (dec_false Shared02.fact859) (dec_false Shared01.fact1378) (dec_false Shared02.fact878) (dec_false Shared02.fact853) (dec_true Shared02.fact845) (dec_false Shared02.fact884) (dec_false fact622) (dec_false Shared02.fact873) (dec_false Shared02.fact864) (dec_true Shared02.fact876) (dec_false Shared02.fact893) (dec_false fact623)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, Shared02.fact902, realises267⟩
-- 00000000000100010000100: sum(long-ray, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness271 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises271 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  Core.mk_realises 1083392 (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_true fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact647, realises271⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact648, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact648) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_true fact669) (dec_false fact670) (dec_false fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact672, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact673, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact673) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_true fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_false fact695) (dec_false fact696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact697, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨Shared02.fact900, fact699, fact700, fact701, Shared02.fact869, Shared02.fact905, Shared02.fact896, Shared02.fact829, Shared02.fact888, Shared02.fact835, Shared02.fact837, Shared02.fact860, Shared02.fact847, Shared02.fact879, Shared02.fact854, Shared02.fact846, Shared02.fact885, fact702, Shared02.fact874, Shared02.fact865, Shared02.fact877, Shared02.fact894, fact703⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true Shared02.fact900) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_true Shared02.fact869) (dec_false Shared02.fact905) (dec_false Shared02.fact896) (dec_false Shared02.fact829) (dec_false Shared02.fact888) (dec_false Shared02.fact835) (dec_false Shared02.fact837) (dec_false Shared02.fact860) (dec_true Shared02.fact847) (dec_false Shared02.fact879) (dec_false Shared02.fact854) (dec_true Shared02.fact846) (dec_false Shared02.fact885) (dec_false fact702) (dec_false Shared02.fact874) (dec_false Shared02.fact865) (dec_true Shared02.fact877) (dec_false Shared02.fact894) (dec_false fact703)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, Shared02.fact903, realises275⟩
-- 00000000000110010000100: open-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness278 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact704, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises278 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  Core.mk_realises 1087488 (dec_false fact704) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_true fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725) (dec_false fact726) (dec_false fact727)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact728, realises278⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_true fact741) (dec_true fact742) (dec_false fact743) (dec_true fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_false fact751) (dec_false fact752)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact753, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_true fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_false fact768) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact777, realises291⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact27, fact31, fact36, fact39, fact41, fact43, fact48, fact51, fact54, fact58, fact60, fact62, fact65, fact67, fact70, fact72, fact75, fact79, fact82, fact85, fact365, fact778, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact27) (dec_false fact31) (dec_false fact36) (dec_false fact39) (dec_false fact41) (dec_false fact43) (dec_false fact48) (dec_false fact51) (dec_false fact54) (dec_false fact58) (dec_false fact60) (dec_true fact62) (dec_false fact65) (dec_false fact67) (dec_false fact70) (dec_false fact72) (dec_false fact75) (dec_false fact79) (dec_false fact82) (dec_false fact85) (dec_true fact365) (dec_true fact778) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact92, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact779, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact779) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_true fact800) (dec_true fact801) (dec_false fact802)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact803, realises338⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨fact24, fact30, fact35, fact38, fact29, fact34, fact47, fact50, fact53, fact57, fact56, fact45, fact64, fact46, fact69, fact185, fact74, fact78, fact81, fact84, fact364, fact363, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false fact24) (dec_false fact30) (dec_false fact35) (dec_false fact38) (dec_false fact29) (dec_false fact34) (dec_false fact47) (dec_false fact50) (dec_false fact53) (dec_false fact57) (dec_false fact56) (dec_true fact45) (dec_false fact64) (dec_false fact46) (dec_false fact69) (dec_true fact185) (dec_false fact74) (dec_false fact78) (dec_false fact81) (dec_false fact84) (dec_true fact364) (dec_true fact363) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, fact33, realises379⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_true fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_true fact825) (dec_false fact826)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact827, realises386⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact851, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact875, realises512⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact876, fact877, fact879, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact878, fact895, fact902, fact903, fact904, fact900, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact876) (dec_false fact877) (dec_false fact879) (dec_false fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact878) (dec_false fact895) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact900) (dec_false fact905) (dec_true fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact907, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact908, fact910, fact912, fact916, fact909, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact911, fact927, fact931, fact932, fact933, fact934, fact935, fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact908) (dec_false fact910) (dec_false fact912) (dec_false fact916) (dec_false fact909) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact911) (dec_false fact927) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact937, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact961, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_true fact984)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact985, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact986, fact987, fact989, fact993, fact994, fact988, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1012, fact1013, fact1014, fact1010, fact1015, fact1016⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact986) (dec_false fact987) (dec_false fact989) (dec_false fact993) (dec_true fact994) (dec_false fact988) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1010) (dec_false fact1015) (dec_true fact1016)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1017, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1018, fact1020, fact1022, fact1026, fact1019, fact1021, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1018) (dec_false fact1020) (dec_false fact1022) (dec_false fact1026) (dec_false fact1019) (dec_false fact1021) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_false fact1037) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1047, realises608⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1048, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1048) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1073, realises693⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1078, fact1079, fact1081, fact1082, fact1084, fact1086, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1098, fact1099, fact1104, fact1105, fact1109, fact1110, fact1111, fact1113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1078) (dec_true fact1079) (dec_true fact1081) (dec_true fact1082) (dec_true fact1084) (dec_true fact1086) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1098) (dec_false fact1099) (dec_false fact1104) (dec_false fact1105) (dec_true fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1115, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨Shared03.fact1678, fact1116, fact1117, fact1118, Shared03.fact1651, Shared03.fact1685, Shared03.fact1674, Shared03.fact1624, Shared03.fact1665, Shared03.fact1631, Shared03.fact1637, Shared03.fact1645, Shared00.fact1466, Shared03.fact1659, Shared03.fact1642, fact1119, fact1120, fact1121, fact1122, Shared03.fact1649, Shared03.fact1656, Shared03.fact1669, Shared03.fact1634⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false Shared03.fact1678) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false Shared03.fact1651) (dec_false Shared03.fact1685) (dec_false Shared03.fact1674) (dec_false Shared03.fact1624) (dec_true Shared03.fact1665) (dec_false Shared03.fact1631) (dec_false Shared03.fact1637) (dec_false Shared03.fact1645) (dec_false Shared00.fact1466) (dec_false Shared03.fact1659) (dec_false Shared03.fact1642) (dec_true fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true Shared03.fact1649) (dec_false Shared03.fact1656) (dec_false Shared03.fact1669) (dec_true Shared03.fact1634)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, Shared03.fact1682, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared03.fact1677, Shared02.fact227, Shared02.fact211, Shared02.fact228, fact1123, Shared03.fact1684, Shared03.fact1673, Shared03.fact1623, Shared03.fact1664, Shared03.fact1630, Shared03.fact1636, Shared03.fact1644, Shared02.fact201, Shared03.fact1658, Shared03.fact1641, Shared02.fact199, Shared02.fact214, Shared02.fact230, Shared02.fact208, Shared03.fact1648, Shared03.fact1655, Shared03.fact1668, Shared03.fact1633⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared03.fact1677) (dec_false Shared02.fact227) (dec_false Shared02.fact211) (dec_false Shared02.fact228) (dec_true fact1123) (dec_false Shared03.fact1684) (dec_false Shared03.fact1673) (dec_false Shared03.fact1623) (dec_true Shared03.fact1664) (dec_false Shared03.fact1630) (dec_false Shared03.fact1636) (dec_false Shared03.fact1644) (dec_false Shared02.fact201) (dec_false Shared03.fact1658) (dec_false Shared03.fact1641) (dec_true Shared02.fact199) (dec_false Shared02.fact214) (dec_false Shared02.fact230) (dec_false Shared02.fact208) (dec_true Shared03.fact1648) (dec_false Shared03.fact1655) (dec_false Shared03.fact1668) (dec_true Shared03.fact1633)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared03.fact1681, realises715⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1124, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1124) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1149, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1150, fact1151, fact1153, fact1157, fact1158, fact1152, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1176, fact1177, fact1178, fact1174, fact1179, fact1180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1150) (dec_false fact1151) (dec_false fact1153) (dec_false fact1157) (dec_true fact1158) (dec_false fact1152) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_false fact1169) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_false fact1174) (dec_false fact1179) (dec_true fact1180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1181, realises727⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact1202) (dec_false fact1203) (dec_true fact1204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1205, realises741⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_true fact1210) (dec_true fact1211) (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_false fact1227) (dec_true fact1228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1229, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1230, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1230) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_true fact1236) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_true fact1253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1254, realises746⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275) (dec_false fact1276) (dec_true fact1277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1278, realises748⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1279, fact1281, fact1283, fact1287, fact1280, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1282, fact1298, fact1302, fact1303, fact1304, fact1305, fact1300, fact1306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1279) (dec_false fact1281) (dec_false fact1283) (dec_false fact1287) (dec_false fact1280) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1282) (dec_false fact1298) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1300) (dec_true fact1306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1307, realises749⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1308, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1308) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_true fact1331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1332, realises753⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1333, fact1335, fact1337, fact1341, fact1334, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1336, fact1352, fact1356, fact1357, fact1358, fact1359, fact1354, fact1360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1333) (dec_false fact1335) (dec_false fact1337) (dec_false fact1341) (dec_false fact1334) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1336) (dec_false fact1352) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_true fact1359) (dec_false fact1354) (dec_true fact1360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1361, realises755⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1362, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1362) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_true fact1375) (dec_true fact1376) (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_false fact1385) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1387, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1388, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1388) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_true fact1400) (dec_true fact1401) (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_false fact1410) (dec_true fact1411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1412, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1413, fact1414, fact1415, fact1416, fact1417, fact1419, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_true fact1419) (dec_true fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426) (dec_true fact1427) (dec_true fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1436) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1440, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1441, fact1442, fact1443, fact1444, fact451, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact459, fact461, fact463, fact467, fact469, fact471, fact1451, fact1452, fact475, fact477, fact479, fact1453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1441) (dec_true fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact451) (dec_true fact1445) (dec_true fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact459) (dec_true fact461) (dec_true fact463) (dec_false fact467) (dec_false fact469) (dec_false fact471) (dec_false fact1451) (dec_false fact1452) (dec_false fact475) (dec_true fact477) (dec_false fact479) (dec_true fact1453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact482, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_false fact1475) (dec_true fact1476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1477, realises810⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_true fact1498) (dec_false fact1499) (dec_true fact1500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1501, realises812⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_true fact1522) (dec_false fact1523) (dec_true fact1524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1525, realises814⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_false fact1547) (dec_true fact1548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1549, realises817⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1550, fact1552, fact1554, fact1558, fact1551, fact1553, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1573, fact1574, fact1575, fact1576, fact1571, fact1577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1550) (dec_false fact1552) (dec_false fact1554) (dec_false fact1558) (dec_false fact1551) (dec_false fact1553) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_false fact1569) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_false fact1571) (dec_true fact1577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1578, realises818⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1579, fact1580, fact1582, fact1586, fact1587, fact1581, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1602, fact1603, fact1604, fact1605, fact1600, fact1606⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1579) (dec_false fact1580) (dec_false fact1582) (dec_false fact1586) (dec_true fact1587) (dec_false fact1581) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true fact1605) (dec_false fact1600) (dec_true fact1606)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1607, realises820⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1608, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1608) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_true fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_true fact1629) (dec_false fact1630) (dec_true fact1631)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1632, realises822⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1633, fact1635, fact1637, fact1641, fact1634, fact1636, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1656, fact1657, fact1658, fact1659, fact1654, fact1660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1633) (dec_false fact1635) (dec_false fact1637) (dec_false fact1641) (dec_false fact1634) (dec_false fact1636) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_true fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_false fact1652) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_false fact1654) (dec_true fact1660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1661, realises824⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1662, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1662) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676) (dec_false fact1677) (dec_true fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true fact1683) (dec_false fact1684) (dec_true fact1685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1686, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1687, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1687) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_true fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_false fact1702) (dec_true fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_true fact1708) (dec_false fact1709) (dec_true fact1710)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1711, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_true fact1716) (dec_true fact1717) (dec_true fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_false fact1726) (dec_true fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_true fact1732) (dec_false fact1733) (dec_true fact1734)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1735, realises841⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨Shared03.fact616, Shared03.fact609, Shared03.fact620, Shared03.fact608, Shared03.fact632, fact1418, fact1420, Shared03.fact615, Shared03.fact638, Shared03.fact618, Shared03.fact617, Shared03.fact631, Shared03.fact619, Shared03.fact630, Shared03.fact627, fact744, Shared03.fact637, Shared03.fact626, Shared03.fact634, Shared03.fact613, Shared03.fact635, Shared03.fact633, fact1438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true Shared03.fact616) (dec_true Shared03.fact609) (dec_true Shared03.fact620) (dec_true Shared03.fact608) (dec_true Shared03.fact632) (dec_true fact1418) (dec_true fact1420) (dec_false Shared03.fact615) (dec_false Shared03.fact638) (dec_false Shared03.fact618) (dec_false Shared03.fact617) (dec_true Shared03.fact631) (dec_true Shared03.fact619) (dec_true Shared03.fact630) (dec_false Shared03.fact627) (dec_true fact744) (dec_false Shared03.fact637) (dec_false Shared03.fact626) (dec_false Shared03.fact634) (dec_false Shared03.fact613) (dec_true Shared03.fact635) (dec_false Shared03.fact633) (dec_true fact1438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, Shared03.fact639, realises843⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_true fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_true fact1756) (dec_true fact1757) (dec_true fact1758)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1759, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1760, fact1762, fact1764, fact1768, fact1761, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1763, fact1779, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1760) (dec_false fact1762) (dec_false fact1764) (dec_false fact1768) (dec_false fact1761) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_true fact1775) (dec_true fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1763) (dec_false fact1779) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_true fact1785) (dec_true fact1786) (dec_true fact1787)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1788, realises902⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_true fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_true fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_true fact1809) (dec_true fact1810) (dec_true fact1811)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1812, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1813, fact1815, fact1817, fact1821, fact1814, fact1816, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1813) (dec_false fact1815) (dec_false fact1817) (dec_false fact1821) (dec_false fact1814) (dec_false fact1816) (dec_false fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_true fact1827) (dec_true fact1828) (dec_false fact1829) (dec_false fact1830) (dec_true fact1831) (dec_false fact1832) (dec_false fact1835) (dec_false fact1836) (dec_false fact1837) (dec_true fact1838) (dec_true fact1839) (dec_true fact1840)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1841, realises965⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1077, fact1076, fact1080, fact1075, fact1083, fact1085, fact1087, fact1844, fact1848, fact1850, fact1849, fact1851, fact1854, fact1847, fact1855, fact1097, fact1856, fact1103, fact1857, fact1108, fact1845, fact1106, fact1112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1077) (dec_true fact1076) (dec_true fact1080) (dec_true fact1075) (dec_true fact1083) (dec_true fact1085) (dec_true fact1087) (dec_false fact1844) (dec_false fact1848) (dec_false fact1850) (dec_false fact1849) (dec_false fact1851) (dec_false fact1854) (dec_false fact1847) (dec_false fact1855) (dec_true fact1097) (dec_false fact1856) (dec_false fact1103) (dec_false fact1857) (dec_true fact1108) (dec_true fact1845) (dec_true fact1106) (dec_true fact1112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1114, realises1064⟩
-- 00001100100000000001000: jia-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1257 : (¬(TopologyByExample.TDSpace TopologyByExample.JiaDcpo)) ∧ (¬(T1Space TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JiaDcpo)) ∧ (¬(T2Space TopologyByExample.JiaDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.JiaDcpo) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.JiaDcpo) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JiaDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JiaDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JiaDcpo)) ∧ (¬(CompactSpace TopologyByExample.JiaDcpo)) ∧ (¬(LocallyCompactSpace TopologyByExample.JiaDcpo)) ∧ (¬(PrespectralSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JiaDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JiaDcpo)) ∧ (¬(Finite TopologyByExample.JiaDcpo)) ∧ (Countable TopologyByExample.JiaDcpo) ∧ (¬(FirstCountableTopology TopologyByExample.JiaDcpo)) ∧ (¬(SecondCountableTopology TopologyByExample.JiaDcpo)) ∧ (¬(BaireSpace TopologyByExample.JiaDcpo)) := ⟨fact1864, fact1865, fact1867, fact1868, fact1869, fact1860, fact1861, fact1863, fact1858, fact1873, fact1872, fact1874, fact1875, fact1871, fact1876, fact1866, fact1877, fact1882, fact1883, fact1884, fact1862, fact1885, fact1870⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1257 : Core.studyRow (TopologyByExample.JiaDcpo) = (fun i ↦ (524592 : Nat).testBit i.val) :=
  Core.mk_realises 524592 (dec_false fact1864) (dec_false fact1865) (dec_false fact1867) (dec_false fact1868) (dec_true fact1869) (dec_true fact1860) (dec_false fact1861) (dec_false fact1863) (dec_true fact1858) (dec_false fact1873) (dec_false fact1872) (dec_false fact1874) (dec_false fact1875) (dec_false fact1871) (dec_false fact1876) (dec_false fact1866) (dec_false fact1877) (dec_false fact1882) (dec_false fact1883) (dec_true fact1884) (dec_false fact1862) (dec_false fact1885) (dec_false fact1870)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JiaDcpo), inferInstance, fact1859, realises1257⟩
-- 00001100100010000001000: open-extension(jia-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1258 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) := ⟨fact1886, fact1888, fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1258 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)) = (fun i ↦ (528688 : Nat).testBit i.val) :=
  Core.mk_realises 528688 (dec_false fact1886) (dec_false fact1888) (dec_false fact1889) (dec_false fact1890) (dec_true fact1891) (dec_true fact1892) (dec_false fact1893) (dec_false fact1894) (dec_true fact1895) (dec_false fact1896) (dec_false fact1897) (dec_false fact1898) (dec_true fact1899) (dec_false fact1900) (dec_false fact1901) (dec_false fact1902) (dec_false fact1903) (dec_false fact1904) (dec_false fact1905) (dec_true fact1906) (dec_false fact1907) (dec_false fact1908) (dec_false fact1909)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)), inferInstance, fact1910, realises1258⟩
-- 00001100100000000001001: closed-extension(jia-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1259 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) := ⟨fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931, fact1932, fact1933⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1259 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)) = (fun i ↦ (4718896 : Nat).testBit i.val) :=
  Core.mk_realises 4718896 (dec_false fact1911) (dec_false fact1912) (dec_false fact1913) (dec_false fact1914) (dec_true fact1915) (dec_true fact1916) (dec_false fact1917) (dec_false fact1918) (dec_true fact1919) (dec_false fact1920) (dec_false fact1921) (dec_false fact1922) (dec_false fact1923) (dec_false fact1924) (dec_false fact1925) (dec_false fact1926) (dec_false fact1927) (dec_false fact1928) (dec_false fact1929) (dec_true fact1930) (dec_false fact1931) (dec_false fact1932) (dec_true fact1933)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1259 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)), inferInstance, fact1934, realises1259⟩
-- 00001100100010000001001: open-extension(closed-extension(jia-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1260 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) := ⟨fact1935, fact1936, fact1938, fact1943, fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1937, fact1955, fact1958, fact1959, fact1960, fact1961, fact1962, fact1963⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1260 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) = (fun i ↦ (4722992 : Nat).testBit i.val) :=
  Core.mk_realises 4722992 (dec_false fact1935) (dec_false fact1936) (dec_false fact1938) (dec_false fact1943) (dec_true fact1944) (dec_true fact1945) (dec_false fact1946) (dec_false fact1947) (dec_true fact1948) (dec_false fact1949) (dec_false fact1950) (dec_false fact1951) (dec_true fact1952) (dec_false fact1953) (dec_false fact1954) (dec_false fact1937) (dec_false fact1955) (dec_false fact1958) (dec_false fact1959) (dec_true fact1960) (dec_false fact1961) (dec_false fact1962) (dec_true fact1963)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1260 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))), inferInstance, fact1964, realises1260⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
